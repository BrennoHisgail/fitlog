import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fitlog/core/database/app_database.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  Future<void> criarTreinoComExercicio() async {
    final agora = DateTime.now();
    await db
        .into(db.exercicios)
        .insert(
          ExerciciosCompanion.insert(
            id: 'ex1',
            updatedAt: agora,
            nome: 'Supino reto',
            grupoMuscular: 'Peito',
            equipamento: 'Barra',
          ),
        );
    await db
        .into(db.treinos)
        .insert(
          TreinosCompanion.insert(id: 't1', updatedAt: agora, nome: 'Treino A'),
        );
    await db
        .into(db.treinoExercicios)
        .insert(
          TreinoExerciciosCompanion.insert(
            id: 'te1',
            updatedAt: agora,
            treinoId: 't1',
            exercicioId: 'ex1',
            ordem: 0,
            series: 4,
            repeticoes: 10,
          ),
        );
  }

  test('registro novo nasce como pendingCreate', () async {
    await criarTreinoComExercicio();
    final ex = await db.select(db.exercicios).getSingle();
    expect(ex.syncStatus, SyncStatus.pendingCreate);
    expect(ex.deletedAt, isNull);
  });

  test('chave estrangeira inválida é rejeitada', () async {
    await expectLater(
      db
          .into(db.treinoExercicios)
          .insert(
            TreinoExerciciosCompanion.insert(
              id: 'x',
              updatedAt: DateTime.now(),
              treinoId: 'nao-existe',
              exercicioId: 'nao-existe',
              ordem: 0,
              series: 3,
              repeticoes: 10,
            ),
          ),
      throwsA(isA<SqliteException>()),
    );
  });

  test('sessão e séries registram o treino executado', () async {
    await criarTreinoComExercicio();
    final agora = DateTime.now();
    await db
        .into(db.sessoesTreino)
        .insert(
          SessoesTreinoCompanion.insert(
            id: 's1',
            updatedAt: agora,
            treinoId: 't1',
            dataHora: agora,
          ),
        );
    await db
        .into(db.seriesRealizadas)
        .insert(
          SeriesRealizadasCompanion.insert(
            id: 'sr1',
            updatedAt: agora,
            sessaoId: 's1',
            exercicioId: 'ex1',
            numeroSerie: 1,
            repeticoes: const Value(10),
            cargaKg: const Value(40),
          ),
        );
    final series = await db.select(db.seriesRealizadas).get();
    expect(series.single.cargaKg, 40);
  });

  test('limparTudo apaga dados e configs respeitando as FKs', () async {
    await criarTreinoComExercicio();
    await db.salvarConfig('ultima_sync', '2026-11-19');
    await db.limparTudo();
    expect(await db.select(db.exercicios).get(), isEmpty);
    expect(await db.lerConfig('ultima_sync'), isNull);
  });
}
