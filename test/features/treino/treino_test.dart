import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fitlog/core/database/app_database.dart';
import 'package:fitlog/features/exercicio/data/exercicio_repository.dart';
import 'package:fitlog/features/treino/cubit/treino_cubit.dart';
import 'package:fitlog/features/treino/data/treino_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late TreinoRepository repo;
  late List<ExercicioData> ex;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = TreinoRepository(db);
    final exRepo = ExercicioRepository(db);
    for (final nome in ['Supino', 'Crucifixo', 'Tríceps']) {
      await exRepo.salvar(
        nome: nome,
        grupoMuscular: 'Peito',
        equipamento: 'Barra',
      );
    }
    ex = await exRepo.watchTodos().first; // ordem alfabética
  });

  tearDown(() => db.close());

  ItemEdicao item(ExercicioData e, {String? id, int s = 3, int r = 10}) =>
      ItemEdicao(id: id, exercicio: e, series: s, repeticoes: r);

  test('cria ficha com exercícios em ordem', () async {
    await repo.salvar(
      nome: 'Treino A',
      diaSemana: 3,
      ativo: true,
      itens: [item(ex[2]), item(ex[0], s: 4, r: 8)],
    );
    final f = (await repo.watchFichas().first).single;
    expect(f.treino.nome, 'Treino A');
    expect(f.itens.map((i) => i.exercicio.nome), ['Tríceps', 'Crucifixo']);
    expect(f.itens[1].item.series, 4);
    expect(f.pendente, isTrue);
  });

  test('editar: reordena, remove e adiciona sem recriar os mantidos', () async {
    final id = await repo.salvar(
      nome: 'A',
      ativo: true,
      itens: [item(ex[0]), item(ex[1]), item(ex[2])],
    );
    await db
        .update(db.treinoExercicios)
        .write(
          const TreinoExerciciosCompanion(syncStatus: Value(SyncStatus.synced)),
        );
    final antes = (await repo.watchFichas().first).single.itens;

    // Tira o 2º, inverte os outros dois e adiciona um repetido (novo item).
    await repo.salvar(
      id: id,
      nome: 'A',
      ativo: true,
      itens: [
        item(ex[2], id: antes[2].item.id),
        item(ex[0], id: antes[0].item.id),
      ],
    );

    final depois = (await repo.watchFichas().first).single.itens;
    expect(depois.map((i) => i.exercicio.nome), ['Tríceps', 'Crucifixo']);
    expect(depois.map((i) => i.item.id), [antes[2].item.id, antes[0].item.id]);

    final todos = await db.select(db.treinoExercicios).get();
    final removido = todos.firstWhere((t) => t.id == antes[1].item.id);
    expect(removido.deletedAt, isNotNull);
    expect(removido.syncStatus, SyncStatus.pendingDelete);
  });

  test('item sem mudança não volta a ficar pendente', () async {
    final id = await repo.salvar(nome: 'A', ativo: true, itens: [item(ex[0])]);
    await db
        .update(db.treinoExercicios)
        .write(
          const TreinoExerciciosCompanion(syncStatus: Value(SyncStatus.synced)),
        );
    final te = (await repo.watchFichas().first).single.itens.single.item;

    await repo.salvar(
      id: id,
      nome: 'A renomeado',
      ativo: true,
      itens: [item(ex[0], id: te.id)],
    );

    final depois = await db.select(db.treinoExercicios).getSingle();
    expect(depois.syncStatus, SyncStatus.synced);
  });

  test('remover ficha é lógico e mantém sessões', () async {
    final id = await repo.salvar(nome: 'A', ativo: true, itens: [item(ex[0])]);
    await db
        .into(db.sessoesTreino)
        .insert(
          SessoesTreinoCompanion.insert(
            id: 's1',
            updatedAt: DateTime.now().toUtc(),
            treinoId: id,
            dataHora: DateTime.now().toUtc(),
          ),
        );
    expect(await repo.contarSessoes(id), 1);
    await repo.remover(id);
    expect(await repo.watchFichas().first, isEmpty);
    expect(await db.select(db.sessoesTreino).get(), hasLength(1));
  });

  test('cubit: validações e ficha do dia', () async {
    final cubit = TreinoCubit(repo)..carregar();
    await pumpEventQueue();
    expect(await cubit.salvar(nome: 'A', ativo: true, itens: []), isFalse);
    expect(
      await cubit.salvar(nome: ' ', ativo: true, itens: [item(ex[0])]),
      isFalse,
    );
    await cubit.salvar(
      nome: 'Quarta',
      diaSemana: 3,
      ativo: true,
      itens: [item(ex[0])],
    );
    await cubit.salvar(
      nome: 'Quarta inativa',
      diaSemana: 3,
      ativo: false,
      itens: [item(ex[1])],
    );
    await pumpEventQueue();
    expect(cubit.fichaDoDia(3)?.treino.nome, 'Quarta');
    expect(cubit.fichaDoDia(4), isNull);
    await cubit.close();
  });
}
