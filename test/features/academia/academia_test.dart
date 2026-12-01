import 'package:drift/native.dart';
import 'package:drift/drift.dart' show Value;
import 'package:fitlog/core/database/app_database.dart';
import 'package:fitlog/features/academia/cubit/academia_cubit.dart';
import 'package:fitlog/features/academia/data/academia_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late AcademiaRepository repo;
  late AcademiaCubit cubit;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = AcademiaRepository(db);
    cubit = AcademiaCubit(repo);
  });

  tearDown(() async {
    await cubit.close();
    await db.close();
  });

  Future<void> esperar() => pumpEventQueue();

  test('estados: carregando -> vazio -> sucesso -> carregado', () async {
    final estados = <CrudState<AcademiaData>>[];
    final sub = cubit.stream.listen(estados.add);

    cubit.carregar();
    await esperar();
    await cubit.salvar(nome: '  Academia Centro ', endereco: '');
    await esperar();
    await sub.cancel();

    expect(estados[0], isA<CrudCarregando<AcademiaData>>());
    expect(estados[1], isA<CrudVazio<AcademiaData>>());
    expect(
      estados,
      contains(const CrudSucesso<AcademiaData>('Academia cadastrada.')),
    );
    final carregado = estados.whereType<CrudCarregado<AcademiaData>>().last;
    expect(carregado.itens.single.nome, 'Academia Centro');
    expect(carregado.itens.single.endereco, isNull);
    expect(carregado.itens.single.syncStatus, SyncStatus.pendingCreate);
  });

  test('nome vazio é recusado com erro de ação', () async {
    cubit.carregar();
    await esperar();
    final ok = await cubit.salvar(nome: '   ');
    expect(ok, isFalse);
    expect(await repo.watchTodas().first, isEmpty);
  });

  test('editar marca pendente e remover é exclusão lógica', () async {
    await repo.salvar(nome: 'A');
    final a = (await repo.watchTodas().first).single;
    await (db.update(
      db.academias,
    )).write(const AcademiasCompanion(syncStatus: Value(SyncStatus.synced)));

    await repo.salvar(id: a.id, nome: 'B');
    final editada = (await repo.watchTodas().first).single;
    expect(editada.nome, 'B');
    expect(editada.syncStatus, SyncStatus.pendingUpdate);

    await repo.remover(a.id);
    expect(await repo.watchTodas().first, isEmpty);
    final noBanco = await db.select(db.academias).getSingle();
    expect(noBanco.deletedAt, isNotNull);
    expect(noBanco.syncStatus, SyncStatus.pendingDelete);
  });

  test('sugere a academia mais próxima dentro de 500 m', () async {
    // Duas academias a ~1,1 km uma da outra.
    await repo.salvar(nome: 'Perto', latitude: -27.5954, longitude: -48.5480);
    await repo.salvar(nome: 'Longe', latitude: -27.6054, longitude: -48.5480);
    await repo.salvar(nome: 'Sem GPS');

    final aqui = (latitude: -27.5960, longitude: -48.5482); // ~70 m da "Perto"
    expect((await repo.maisProxima(aqui))?.nome, 'Perto');

    final nenhuma = (latitude: -27.70, longitude: -48.60);
    expect(await repo.maisProxima(nenhuma), isNull);
  });
}
