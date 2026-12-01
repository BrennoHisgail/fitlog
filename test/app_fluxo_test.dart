import 'package:drift/native.dart';
import 'package:fitlog/app.dart';
import 'package:fitlog/core/database/app_database.dart';
import 'package:fitlog/core/fotos/foto_service.dart';
import 'package:fitlog/core/localizacao/localizacao_service.dart';
import 'package:fitlog/core/ui/formato.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'core/sync/sync_service_test.dart' show FakeRemote;
import 'features/auth/auth_cubit_test.dart' show FakeAuthRepository;

class GpsNegado implements LocalizacaoService {
  @override
  Future<Coordenada> posicaoAtual() async =>
      throw const LocalizacaoFalha('Permissão de localização negada.');
}

class SemFoto implements FotoService {
  @override
  Future<String?> obter(OrigemFoto origem, {required String nomeBase}) async =>
      null;
}

/// Percorre o app de verdade (telas, Cubits e banco), como um usuário:
/// convidado offline -> cria ficha -> faz o treino -> vê o histórico.
void main() {
  testWidgets('fluxo principal como convidado', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    final db = AppDatabase(NativeDatabase.memory());
    final auth = FakeAuthRepository()..online = false;
    final remote = FakeRemote()..autenticado = false;

    await tester.pumpWidget(
      FitLogApp(
        database: db,
        authRepository: auth,
        remoteGateway: remote,
        localizacao: GpsNegado(),
        fotos: SemFoto(),
      ),
    );
    await tester.pumpAndSettle();

    // Boas-vindas -> convidado.
    expect(find.text('FitLog'), findsOneWidget);
    await tester.tap(find.text('Continuar sem conta'));
    await tester.pumpAndSettle();
    expect(
      find.text('Crie uma conta para não perder seus dados.'),
      findsOneWidget,
    );

    // Catálogo inicial criado.
    await tester.tap(find.text('Exercícios').last);
    await tester.pumpAndSettle();
    expect(find.text('Abdominal supra'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextField, 'Buscar exercício'),
      'supino',
    );
    await tester.pumpAndSettle();
    expect(find.text('Supino reto'), findsOneWidget);
    expect(find.text('Abdominal supra'), findsNothing);

    // Nova ficha para hoje com o supino.
    await tester.tap(find.text('Treinos').last);
    await tester.pumpAndSettle();
    expect(find.text('Nenhuma ficha ainda'), findsOneWidget);
    await tester.tap(find.text('Criar ficha'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextField, 'Nome *'),
      'Treino A',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Objetivo'),
      'Peito e Tríceps',
    );
    await tester.tap(find.text(siglaDia(DateTime.now().weekday)));
    await tester.tap(find.text('Adicionar'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Buscar'), 'supino');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supino reto'));
    await tester.pump();
    await tester.tap(find.text('Adicionar (1)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salvar ficha'));
    await tester.pumpAndSettle();

    // Card "Treino de hoje".
    expect(find.text('TREINO DE HOJE'), findsOneWidget);
    expect(find.text('Treino A'), findsWidgets);
    await tester.tap(find.text('Iniciar treino'));
    await tester.pumpAndSettle();

    // GPS negado: escolhe "Sem academia" e inicia.
    expect(find.text('Permissão de localização negada.'), findsOneWidget);
    await tester.tap(find.text('Iniciar Treino A'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // Registro: 3 séries planejadas; faz a primeira.
    expect(find.text('Exercício 1 de 1'), findsOneWidget);
    await tester.enterText(find.byType(TextField).at(0), '40');
    await tester.enterText(find.byType(TextField).at(1), '10');
    await tester.tap(find.byTooltip('Concluir série').first);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byTooltip('Corrigir série'), findsOneWidget);

    await tester.tap(find.text('Finalizar treino'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('Finalizar'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Treino salvo!'), findsOneWidget);

    // Histórico.
    await tester.tap(find.text('Histórico').last);
    await tester.pumpAndSettle();
    expect(find.text('ESTA SEMANA'), findsOneWidget);
    expect(find.text('1 série'), findsOneWidget);
    expect(find.text('400 kg'), findsOneWidget);
    expect(find.text('Só no aparelho'), findsOneWidget);

    await db.close();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
