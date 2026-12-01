import 'package:drift/drift.dart';
import 'package:equatable/equatable.dart';

import '../../../core/database/app_database.dart';
import '../../../core/sync/sync_utils.dart';
import '../../treino/data/treino_repository.dart';

/// Linha do histórico.
class SessaoResumo extends Equatable {
  const SessaoResumo({
    required this.sessao,
    required this.treinoNome,
    required this.academiaNome,
    required this.series,
    required this.volumeKg,
    required this.pendente,
  });

  final SessaoTreinoData sessao;
  final String treinoNome;
  final String? academiaNome;

  /// Séries concluídas.
  final int series;

  /// Soma de carga × repetições.
  final double volumeKg;
  final bool pendente;

  @override
  List<Object?> get props => [
    sessao,
    treinoNome,
    academiaNome,
    series,
    volumeKg,
    pendente,
  ];
}

/// Sessão em andamento (para o card "Continuar treino").
class SessaoAtiva extends Equatable {
  const SessaoAtiva({required this.sessao, required this.treinoNome});

  final SessaoTreinoData sessao;
  final String treinoNome;

  @override
  List<Object?> get props => [sessao, treinoNome];
}

/// O que foi feito na última sessão, por número da série.
typedef UltimaVez = Map<int, ({double? cargaKg, int? repeticoes})>;

class ExercicioNaSessao extends Equatable {
  const ExercicioNaSessao({
    required this.exercicio,
    required this.series,
    required this.repeticoesPlanejadas,
    required this.ultimaVez,
  });

  final ExercicioData exercicio;
  final List<SerieRealizadaData> series;
  final int? repeticoesPlanejadas;
  final UltimaVez ultimaVez;

  int get concluidas => series.where((s) => s.repeticoes != null).length;

  @override
  List<Object?> get props => [
    exercicio,
    series,
    repeticoesPlanejadas,
    ultimaVez,
  ];
}

class SessaoDetalhe extends Equatable {
  const SessaoDetalhe({
    required this.sessao,
    required this.treino,
    required this.academia,
    required this.exercicios,
  });

  final SessaoTreinoData sessao;
  final TreinoData treino;
  final AcademiaData? academia;
  final List<ExercicioNaSessao> exercicios;

  bool get emAndamento => sessao.fim == null;
  int get seriesConcluidas => exercicios.fold(0, (t, e) => t + e.concluidas);

  @override
  List<Object?> get props => [sessao, treino, academia, exercicios];
}

class SessaoRepository {
  SessaoRepository(this._db);

  final AppDatabase _db;

  // ------------------------------------------------------------- leitura

  Stream<SessaoAtiva?> watchEmAndamento() {
    final s = _db.sessoesTreino;
    final t = _db.treinos;
    final query = _db.select(s).join([innerJoin(t, t.id.equalsExp(s.treinoId))])
      ..where(s.fim.isNull() & s.deletedAt.isNull())
      ..orderBy([OrderingTerm.desc(s.dataHora)])
      ..limit(1);
    return query.watchSingleOrNull().map(
      (l) => l == null
          ? null
          : SessaoAtiva(
              sessao: l.readTable(s),
              treinoNome: l.readTable(t).nome,
            ),
    );
  }

  Stream<List<SessaoResumo>> watchHistorico() {
    const concluida =
        'sr.sessao_id = s.id AND sr.deleted_at IS NULL '
        'AND sr.repeticoes IS NOT NULL';
    return _db
        .customSelect(
          'SELECT s.*, t.nome AS treino_nome, a.nome AS academia_nome, '
          '(SELECT COUNT(*) FROM series_realizadas sr WHERE $concluida) '
          '  AS total_series, '
          '(SELECT COALESCE(SUM(sr.carga_kg * sr.repeticoes), 0.0) '
          '  FROM series_realizadas sr WHERE $concluida) AS volume, '
          "(s.sync_status <> 'synced' OR EXISTS(SELECT 1 FROM "
          'series_realizadas sr WHERE sr.sessao_id = s.id '
          "AND sr.sync_status <> 'synced')) AS pendente "
          'FROM sessoes_treino s '
          'JOIN treinos t ON t.id = s.treino_id '
          'LEFT JOIN academias a ON a.id = s.academia_id '
          'WHERE s.deleted_at IS NULL AND s.fim IS NOT NULL '
          'ORDER BY s.data_hora DESC',
          readsFrom: {
            _db.sessoesTreino,
            _db.treinos,
            _db.academias,
            _db.seriesRealizadas,
          },
        )
        .watch()
        .map(
          (linhas) => [
            for (final l in linhas)
              SessaoResumo(
                sessao: _db.sessoesTreino.map(l.data),
                treinoNome: l.read<String>('treino_nome'),
                academiaNome: l.read<String?>('academia_nome'),
                series: l.read<int>('total_series'),
                volumeKg: l.read<double>('volume'),
                pendente: l.read<bool>('pendente'),
              ),
          ],
        );
  }

  /// Sessão com os exercícios (na ordem da ficha) e as séries de cada um.
  /// Atualiza a cada mudança em qualquer tabela envolvida.
  Stream<SessaoDetalhe?> watchDetalhe(String sessaoId) => _db
      .customSelect(
        'SELECT 1',
        readsFrom: {
          _db.sessoesTreino,
          _db.seriesRealizadas,
          _db.exercicios,
          _db.treinos,
          _db.academias,
          _db.treinoExercicios,
        },
      )
      .watch()
      .asyncMap((_) => carregarDetalhe(sessaoId));

  Future<SessaoDetalhe?> carregarDetalhe(String sessaoId) async {
    final sessao = await (_db.select(
      _db.sessoesTreino,
    )..where((s) => s.id.equals(sessaoId))).getSingleOrNull();
    if (sessao == null || sessao.deletedAt != null) return null;
    final treino = await (_db.select(
      _db.treinos,
    )..where((t) => t.id.equals(sessao.treinoId))).getSingle();
    final academia = sessao.academiaId == null
        ? null
        : await (_db.select(
            _db.academias,
          )..where((a) => a.id.equals(sessao.academiaId!))).getSingleOrNull();
    final planejados = {
      for (final te in await (_db.select(
        _db.treinoExercicios,
      )..where((te) => te.treinoId.equals(treino.id))).get())
        te.exercicioId: te.repeticoes,
    };

    final sr = _db.seriesRealizadas;
    final e = _db.exercicios;
    final linhas =
        await (_db.select(sr).join([
                innerJoin(e, e.id.equalsExp(sr.exercicioId)),
              ])
              ..where(sr.sessaoId.equals(sessaoId) & sr.deletedAt.isNull())
              // As séries foram criadas na ordem da ficha: o rowid preserva
              // a ordem dos exercícios.
              ..orderBy([
                OrderingTerm.asc(
                  const CustomExpression('series_realizadas.rowid'),
                ),
              ]))
            .get();

    final porExercicio = <String, (ExercicioData, List<SerieRealizadaData>)>{};
    for (final l in linhas) {
      final ex = l.readTable(e);
      porExercicio.putIfAbsent(ex.id, () => (ex, [])).$2.add(l.readTable(sr));
    }

    return SessaoDetalhe(
      sessao: sessao,
      treino: treino,
      academia: academia,
      exercicios: [
        for (final (ex, series) in porExercicio.values)
          ExercicioNaSessao(
            exercicio: ex,
            series: series
              ..sort((a, b) => a.numeroSerie.compareTo(b.numeroSerie)),
            repeticoesPlanejadas: planejados[ex.id],
            ultimaVez: await ultimaVez(ex.id, excetoSessao: sessaoId),
          ),
      ],
    );
  }

  /// Séries feitas na sessão finalizada mais recente com este exercício.
  Future<UltimaVez> ultimaVez(
    String exercicioId, {
    required String excetoSessao,
  }) async {
    final linhas = await _db
        .customSelect(
          'SELECT sr.sessao_id, sr.numero_serie, sr.carga_kg, sr.repeticoes '
          'FROM series_realizadas sr '
          'JOIN sessoes_treino s ON s.id = sr.sessao_id '
          'WHERE sr.exercicio_id = ? AND s.id <> ? '
          'AND s.fim IS NOT NULL AND s.deleted_at IS NULL '
          'AND sr.deleted_at IS NULL AND sr.repeticoes IS NOT NULL '
          'ORDER BY s.data_hora DESC, sr.numero_serie',
          variables: [Variable(exercicioId), Variable(excetoSessao)],
          readsFrom: {_db.seriesRealizadas, _db.sessoesTreino},
        )
        .get();
    if (linhas.isEmpty) return const {};
    final ultima = linhas.first.read<String>('sessao_id');
    return {
      for (final l in linhas.where(
        (l) => l.read<String>('sessao_id') == ultima,
      ))
        l.read<int>('numero_serie'): (
          cargaKg: l.read<double?>('carga_kg'),
          repeticoes: l.read<int?>('repeticoes'),
        ),
    };
  }

  // ------------------------------------------------------------- escrita

  /// Cria a sessão e as séries planejadas da ficha (vazias).
  Future<String> iniciar(Ficha ficha, {String? academiaId}) =>
      _db.transaction(() async {
        final agora = agoraUtc();
        final id = novoId();
        await _db
            .into(_db.sessoesTreino)
            .insert(
              SessoesTreinoCompanion.insert(
                id: id,
                updatedAt: agora,
                treinoId: ficha.treino.id,
                academiaId: Value(academiaId),
                dataHora: agora,
              ),
            );
        for (final item in ficha.itens) {
          for (var n = 1; n <= item.item.series; n++) {
            await _novaSerie(id, item.exercicio.id, n, agora);
          }
        }
        return id;
      });

  Future<void> _novaSerie(
    String sessaoId,
    String exercicioId,
    int numero,
    DateTime agora,
  ) => _db
      .into(_db.seriesRealizadas)
      .insert(
        SeriesRealizadasCompanion.insert(
          id: novoId(),
          updatedAt: agora,
          sessaoId: sessaoId,
          exercicioId: exercicioId,
          numeroSerie: numero,
        ),
      );

  Future<void> adicionarSerie(String sessaoId, String exercicioId) async {
    final maior = _db.seriesRealizadas.numeroSerie.max();
    final atual =
        await (_db.selectOnly(_db.seriesRealizadas)
              ..addColumns([maior])
              ..where(
                _db.seriesRealizadas.sessaoId.equals(sessaoId) &
                    _db.seriesRealizadas.exercicioId.equals(exercicioId) &
                    _db.seriesRealizadas.deletedAt.isNull(),
              ))
            .getSingle();
    await _novaSerie(
      sessaoId,
      exercicioId,
      (atual.read(maior) ?? 0) + 1,
      agoraUtc(),
    );
  }

  /// Conclui (ou corrige) uma série. `repeticoes` nulo desmarca.
  Future<void> registrarSerie(
    String serieId, {
    required double? cargaKg,
    required int? repeticoes,
  }) => (_db.update(_db.seriesRealizadas)..where((s) => s.id.equals(serieId)))
      .write(
        SeriesRealizadasCompanion(
          cargaKg: Value(cargaKg),
          repeticoes: Value(repeticoes),
          updatedAt: Value(agoraUtc()),
          syncStatus: const Value(SyncStatus.pendingUpdate),
        ),
      );

  /// Encerra a sessão: calcula a duração e descarta as séries puladas.
  Future<void> finalizar(String sessaoId) => _db.transaction(() async {
    final agora = agoraUtc();
    final sessao = await (_db.select(
      _db.sessoesTreino,
    )..where((s) => s.id.equals(sessaoId))).getSingle();
    final minutos = agora.difference(sessao.dataHora).inMinutes;
    await (_db.update(
      _db.sessoesTreino,
    )..where((s) => s.id.equals(sessaoId))).write(
      SessoesTreinoCompanion(
        fim: Value(agora),
        duracaoMinutos: Value(minutos < 1 ? 1 : minutos),
        updatedAt: Value(agora),
        syncStatus: const Value(SyncStatus.pendingUpdate),
      ),
    );
    await (_db.update(_db.seriesRealizadas)..where(
          (s) =>
              s.sessaoId.equals(sessaoId) &
              s.repeticoes.isNull() &
              s.deletedAt.isNull(),
        ))
        .write(
          SeriesRealizadasCompanion(
            deletedAt: Value(agora),
            updatedAt: Value(agora),
            syncStatus: const Value(SyncStatus.pendingDelete),
          ),
        );
  });

  /// Edição posterior (academia, duração e observações).
  Future<void> atualizar(
    String sessaoId, {
    required String? academiaId,
    required int? duracaoMinutos,
    required String? observacoes,
  }) => (_db.update(_db.sessoesTreino)..where((s) => s.id.equals(sessaoId)))
      .write(
        SessoesTreinoCompanion(
          academiaId: Value(academiaId),
          duracaoMinutos: Value(duracaoMinutos),
          observacoes: Value(observacoes),
          updatedAt: Value(agoraUtc()),
          syncStatus: const Value(SyncStatus.pendingUpdate),
        ),
      );

  /// Exclusão lógica da sessão e de todas as suas séries.
  Future<void> remover(String sessaoId) => _db.transaction(() async {
    final agora = agoraUtc();
    await (_db.update(
      _db.sessoesTreino,
    )..where((s) => s.id.equals(sessaoId))).write(
      SessoesTreinoCompanion(
        deletedAt: Value(agora),
        updatedAt: Value(agora),
        syncStatus: const Value(SyncStatus.pendingDelete),
      ),
    );
    await (_db.update(
      _db.seriesRealizadas,
    )..where((s) => s.sessaoId.equals(sessaoId) & s.deletedAt.isNull())).write(
      SeriesRealizadasCompanion(
        deletedAt: Value(agora),
        updatedAt: Value(agora),
        syncStatus: const Value(SyncStatus.pendingDelete),
      ),
    );
  });
}
