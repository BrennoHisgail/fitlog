import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fitlog/core/database/app_database.dart';
import 'package:fitlog/features/exercicio/data/exercicio_repository.dart';
import 'package:fitlog/features/sessao/data/sessao_repository.dart';
import 'package:fitlog/features/treino/data/treino_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late SessaoRepository repo;
  late Ficha ficha;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    repo = SessaoRepository(db);
    final exRepo = ExercicioRepository(db);
    final supino = await exRepo.salvar(
      nome: 'Supino',
      grupoMuscular: 'Peito',
      equipamento: 'Barra',
    );
    final triceps = await exRepo.salvar(
      nome: 'Tríceps',
      grupoMuscular: 'Tríceps',
      equipamento: 'Polia',
    );
    final exs = {for (final e in await exRepo.watchTodos().first) e.id: e};
    final treinoRepo = TreinoRepository(db);
    // Tríceps primeiro na ficha: a sessão deve respeitar essa ordem.
    await treinoRepo.salvar(
      nome: 'Treino A',
      ativo: true,
      itens: [
        ItemEdicao(exercicio: exs[triceps]!, series: 2, repeticoes: 12),
        ItemEdicao(exercicio: exs[supino]!, series: 3, repeticoes: 10),
      ],
    );
    ficha = (await treinoRepo.watchFichas().first).single;
  });

  tearDown(() => db.close());

  Future<SessaoDetalhe> detalhe(String id) async =>
      (await repo.carregarDetalhe(id))!;

  Future<void> fazerSerie(SerieRealizadaData s, double kg, int reps) =>
      repo.registrarSerie(s.id, cargaKg: kg, repeticoes: reps);

  test('iniciar cria as séries planejadas na ordem da ficha', () async {
    final id = await repo.iniciar(ficha);
    final d = await detalhe(id);

    expect(d.emAndamento, isTrue);
    expect(d.exercicios.map((e) => e.exercicio.nome), ['Tríceps', 'Supino']);
    expect(d.exercicios[0].series.map((s) => s.numeroSerie), [1, 2]);
    expect(d.exercicios[1].series, hasLength(3));
    expect(d.exercicios[1].repeticoesPlanejadas, 10);
    expect(d.exercicios[1].ultimaVez, isEmpty);

    final ativa = await repo.watchEmAndamento().first;
    expect(ativa?.sessao.id, id);
    expect(ativa?.treinoNome, 'Treino A');
  });

  test('finalizar calcula duração e descarta séries puladas', () async {
    final id = await repo.iniciar(ficha);
    var d = await detalhe(id);
    await fazerSerie(d.exercicios[1].series[0], 40, 10);
    await fazerSerie(d.exercicios[1].series[1], 42.5, 8);

    await repo.finalizar(id);

    d = await detalhe(id);
    expect(d.emAndamento, isFalse);
    expect(d.sessao.duracaoMinutos, greaterThanOrEqualTo(1));
    expect(d.seriesConcluidas, 2);
    expect(
      d.exercicios.map((e) => e.exercicio.nome),
      ['Supino'],
      reason: 'exercício sem nenhuma série feita sai da sessão',
    );
    expect(await repo.watchEmAndamento().first, isNull);

    final historico = await repo.watchHistorico().first;
    expect(historico.single.series, 2);
    expect(historico.single.volumeKg, 40 * 10 + 42.5 * 8);
    expect(historico.single.treinoNome, 'Treino A');
    expect(historico.single.pendente, isTrue);
  });

  test('"última vez" vem da sessão finalizada mais recente', () async {
    final s1 = await repo.iniciar(ficha);
    var d = await detalhe(s1);
    await fazerSerie(d.exercicios[1].series[0], 40, 10);
    await repo.finalizar(s1);

    // Sessão 2 começa uma hora depois.
    await (db.update(db.sessoesTreino)..where((s) => s.id.equals(s1))).write(
      SessoesTreinoCompanion(
        dataHora: Value(
          DateTime.now().toUtc().subtract(const Duration(hours: 2)),
        ),
      ),
    );
    final s2 = await repo.iniciar(ficha);
    d = await detalhe(s2);
    await fazerSerie(d.exercicios[1].series[0], 45, 8);
    await fazerSerie(d.exercicios[1].series[1], 45, 7);
    await repo.finalizar(s2);

    final s3 = await repo.iniciar(ficha);
    d = await detalhe(s3);
    final supino = d.exercicios[1];
    expect(supino.ultimaVez[1], (cargaKg: 45.0, repeticoes: 8));
    expect(supino.ultimaVez[2], (cargaKg: 45.0, repeticoes: 7));
    expect(supino.ultimaVez[3], isNull);
  });

  test('série extra e desmarcar série', () async {
    final id = await repo.iniciar(ficha);
    var d = await detalhe(id);
    final supinoId = d.exercicios[1].exercicio.id;

    await repo.adicionarSerie(id, supinoId);
    d = await detalhe(id);
    expect(d.exercicios[1].series.last.numeroSerie, 4);

    final serie = d.exercicios[1].series.first;
    await fazerSerie(serie, 40, 10);
    expect((await detalhe(id)).seriesConcluidas, 1);
    await repo.registrarSerie(serie.id, cargaKg: 40, repeticoes: null);
    expect((await detalhe(id)).seriesConcluidas, 0);
  });

  test('editar depois e remover sessão', () async {
    final id = await repo.iniciar(ficha);
    final d = await detalhe(id);
    await fazerSerie(d.exercicios[0].series[0], 20, 12);
    await repo.finalizar(id);

    await repo.atualizar(
      id,
      academiaId: null,
      duracaoMinutos: 55,
      observacoes: 'Ótimo treino',
    );
    final editada = (await repo.watchHistorico().first).single.sessao;
    expect(editada.duracaoMinutos, 55);
    expect(editada.observacoes, 'Ótimo treino');

    await repo.remover(id);
    expect(await repo.watchHistorico().first, isEmpty);
    expect(await repo.carregarDetalhe(id), isNull);
    final series = await db.select(db.seriesRealizadas).get();
    expect(series.every((s) => s.deletedAt != null), isTrue);
  });

  test('histórico mantém nome da ficha removida', () async {
    final id = await repo.iniciar(ficha);
    await fazerSerie((await detalhe(id)).exercicios[0].series[0], 20, 12);
    await repo.finalizar(id);
    await TreinoRepository(db).remover(ficha.treino.id);

    expect((await repo.watchHistorico().first).single.treinoNome, 'Treino A');
  });
}
