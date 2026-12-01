import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fitlog/core/database/app_database.dart';
import 'package:fitlog/core/ui/formato.dart';
import 'package:fitlog/features/exercicio/cubit/exercicio_cubit.dart';
import 'package:fitlog/features/exercicio/data/catalogo.dart';
import 'package:fitlog/features/exercicio/data/exercicio_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late ExercicioRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = ExercicioRepository(db);
  });

  tearDown(() => db.close());

  final agora = DateTime.utc(2026, 11, 19, 10);

  group('catálogo inicial', () {
    test('cria 20 exercícios só quando nunca houve nenhum', () async {
      expect(await criarCatalogoInicialSeVazio(db), isTrue);
      expect(await repo.watchTodos().first, hasLength(20));
      expect(await criarCatalogoInicialSeVazio(db), isFalse);
    });

    test('não recria o que o usuário apagou', () async {
      await criarCatalogoInicialSeVazio(db);
      for (final e in await repo.watchTodos().first) {
        await repo.remover(e.id);
      }
      expect(await criarCatalogoInicialSeVazio(db), isFalse);
      expect(await repo.watchTodos().first, isEmpty);
    });
  });

  test('trocar a foto limpa o foto_url para reenviar', () async {
    final id = await repo.salvar(
      nome: 'Supino',
      grupoMuscular: 'Peito',
      equipamento: 'Barra',
      fotoLocal: '/a.jpg',
    );
    await db
        .update(db.exercicios)
        .write(const ExerciciosCompanion(fotoUrl: Value('u1/e.jpg')));

    // Editar sem trocar a foto mantém tudo.
    await repo.salvar(
      id: id,
      nome: 'Supino reto',
      grupoMuscular: 'Peito',
      equipamento: 'Barra',
    );
    var e = await db.select(db.exercicios).getSingle();
    expect(e.fotoLocal, '/a.jpg');
    expect(e.fotoUrl, 'u1/e.jpg');

    await repo.salvar(
      id: id,
      nome: 'Supino reto',
      grupoMuscular: 'Peito',
      equipamento: 'Barra',
      fotoLocal: '/b.jpg',
    );
    e = await db.select(db.exercicios).getSingle();
    expect(e.fotoLocal, '/b.jpg');
    expect(e.fotoUrl, isNull);
  });

  test('remover tira das fichas mas mantém o histórico', () async {
    final id = await repo.salvar(
      nome: 'Supino',
      grupoMuscular: 'Peito',
      equipamento: 'Barra',
    );
    await db
        .into(db.treinos)
        .insert(TreinosCompanion.insert(id: 't1', updatedAt: agora, nome: 'A'));
    await db
        .into(db.treinoExercicios)
        .insert(
          TreinoExerciciosCompanion.insert(
            id: 'te1',
            updatedAt: agora,
            treinoId: 't1',
            exercicioId: id,
            ordem: 0,
            series: 3,
            repeticoes: 10,
          ),
        );
    expect((await repo.contarUsos(id)).fichas, 1);

    await repo.remover(id);

    expect(await repo.watchTodos().first, isEmpty);
    final te = await db.select(db.treinoExercicios).getSingle();
    expect(te.deletedAt, isNotNull);
    expect((await repo.contarUsos(id)).fichas, 0);
  });

  test('evolução: melhor série de cada sessão finalizada', () async {
    final id = await repo.salvar(
      nome: 'Supino',
      grupoMuscular: 'Peito',
      equipamento: 'Barra',
    );
    await db
        .into(db.treinos)
        .insert(TreinosCompanion.insert(id: 't1', updatedAt: agora, nome: 'A'));
    Future<void> sessao(
      String sid,
      DateTime dia,
      List<double> cargas, {
      bool finalizada = true,
    }) async {
      await db
          .into(db.sessoesTreino)
          .insert(
            SessoesTreinoCompanion.insert(
              id: sid,
              updatedAt: agora,
              treinoId: 't1',
              dataHora: dia,
              fim: Value(finalizada ? dia.add(const Duration(hours: 1)) : null),
            ),
          );
      for (var i = 0; i < cargas.length; i++) {
        await db
            .into(db.seriesRealizadas)
            .insert(
              SeriesRealizadasCompanion.insert(
                id: '$sid-$i',
                updatedAt: agora,
                sessaoId: sid,
                exercicioId: id,
                numeroSerie: i + 1,
                repeticoes: const Value(8),
                cargaKg: Value(cargas[i]),
              ),
            );
      }
    }

    await sessao('s1', DateTime.utc(2026, 11, 5), [40, 40]);
    await sessao('s2', DateTime.utc(2026, 11, 12), [40, 42.5, 41]);
    await sessao('s3', DateTime.utc(2026, 11, 19), [50], finalizada: false);

    final evolucao = await repo.watchEvolucao(id).first;
    expect(evolucao.map((r) => r.cargaKg), [42.5, 40]);
    expect(formatarKg(evolucao.first.cargaKg), '42,5');
  });

  test('cubit exige grupo e equipamento', () async {
    final cubit = ExercicioCubit(repo)..carregar();
    await pumpEventQueue();
    expect(
      await cubit.salvar(nome: 'X', grupoMuscular: null, equipamento: 'Barra'),
      isFalse,
    );
    expect(
      await cubit.salvar(
        nome: 'X',
        grupoMuscular: 'Peito',
        equipamento: 'Barra',
      ),
      isTrue,
    );
    await cubit.close();
  });
}
