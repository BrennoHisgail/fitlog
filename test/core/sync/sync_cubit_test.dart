import 'package:drift/native.dart';
import 'package:fitlog/core/database/app_database.dart';
import 'package:fitlog/core/sync/sync_cubit.dart';
import 'package:fitlog/core/sync/sync_service.dart';
import 'package:flutter_test/flutter_test.dart';

import 'sync_service_test.dart' show FakeRemote;

void main() {
  late AppDatabase db;
  late FakeRemote remote;
  late SyncCubit cubit;
  var online = true;

  setUp(() {
    online = true;
    db = AppDatabase(NativeDatabase.memory());
    remote = FakeRemote();
    cubit = SyncCubit(
      service: SyncService(database: db, remote: remote),
      database: db,
      estaOnline: () => online,
      espera: const Duration(milliseconds: 10),
    );
  });

  tearDown(() async {
    await cubit.close();
    await db.close();
  });

  Future<void> criarTreino() => db
      .into(db.treinos)
      .insert(
        TreinosCompanion.insert(
          id: 't1',
          updatedAt: DateTime.now().toUtc(),
          nome: 'Treino A',
        ),
      );

  Future<void> esperar() =>
      Future<void>.delayed(const Duration(milliseconds: 100));

  test('alteração feita online é enviada sozinha', () async {
    await criarTreino();
    await esperar();
    expect(remote.tabela('treinos'), contains('t1'));
    expect(cubit.state.pendentes, 0);
    expect(cubit.state.etapa, EtapaSync.ocioso);
    expect(cubit.state.ultimaSync, isNotNull);
  });

  test('offline: fica pendente e não tenta enviar', () async {
    online = false;
    await criarTreino();
    await esperar();
    await cubit.sincronizar();
    expect(remote.tabela('treinos'), isEmpty);
    expect(cubit.state.pendentes, 1);
  });

  test('falha do servidor vira estado de erro com mensagem', () async {
    online = false; // evita o envio automático
    await criarTreino();
    await esperar();
    online = true;
    remote.falharNaTabela = 'treinos';
    await cubit.sincronizar();
    expect(cubit.state.etapa, EtapaSync.erro);
    expect(cubit.state.erro, 'Sem conexão.');
    expect(cubit.state.pendentes, 1);
  });
}
