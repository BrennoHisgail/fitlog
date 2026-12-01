import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/sync/sync_utils.dart';

/// Melhor série de uma sessão, para a evolução da carga.
class RegistroCarga {
  const RegistroCarga({
    required this.data,
    required this.cargaKg,
    required this.repeticoes,
  });

  final DateTime data;
  final double cargaKg;
  final int repeticoes;
}

class ExercicioRepository {
  ExercicioRepository(this._db);

  final AppDatabase _db;

  Stream<List<ExercicioData>> watchTodos() =>
      (_db.select(_db.exercicios)
            ..where((e) => e.deletedAt.isNull())
            ..orderBy([(e) => OrderingTerm.asc(e.nome.lower())]))
          .watch();

  /// [fotoLocal] nova (ou `null` para manter a atual). Trocar a foto apaga o
  /// `fotoUrl`, para a sincronização enviar a nova.
  Future<String> salvar({
    String? id,
    required String nome,
    required String grupoMuscular,
    required String equipamento,
    String? ajustes,
    String? fotoLocal,
  }) async {
    final agora = agoraUtc();
    if (id == null) {
      final novo = novoId();
      await _db
          .into(_db.exercicios)
          .insert(
            ExerciciosCompanion.insert(
              id: novo,
              updatedAt: agora,
              nome: nome,
              grupoMuscular: grupoMuscular,
              equipamento: equipamento,
              ajustes: Value(ajustes),
              fotoLocal: Value(fotoLocal),
            ),
          );
      return novo;
    }
    await (_db.update(_db.exercicios)..where((e) => e.id.equals(id))).write(
      ExerciciosCompanion(
        nome: Value(nome),
        grupoMuscular: Value(grupoMuscular),
        equipamento: Value(equipamento),
        ajustes: Value(ajustes),
        fotoLocal: fotoLocal == null ? const Value.absent() : Value(fotoLocal),
        fotoUrl: fotoLocal == null ? const Value.absent() : const Value(null),
        updatedAt: Value(agora),
        syncStatus: const Value(SyncStatus.pendingUpdate),
      ),
    );
    return id;
  }

  /// Exclusão lógica: as séries já registradas continuam no histórico.
  /// O exercício sai das fichas em que estava.
  Future<void> remover(String id) => _db.transaction(() async {
    final agora = agoraUtc();
    await (_db.update(_db.exercicios)..where((e) => e.id.equals(id))).write(
      ExerciciosCompanion(
        deletedAt: Value(agora),
        updatedAt: Value(agora),
        syncStatus: const Value(SyncStatus.pendingDelete),
      ),
    );
    await (_db.update(
      _db.treinoExercicios,
    )..where((te) => te.exercicioId.equals(id) & te.deletedAt.isNull())).write(
      TreinoExerciciosCompanion(
        deletedAt: Value(agora),
        updatedAt: Value(agora),
        syncStatus: const Value(SyncStatus.pendingDelete),
      ),
    );
  });

  /// Em quantas fichas (ativas) e sessões o exercício aparece.
  Future<({int fichas, int sessoes})> contarUsos(String id) async {
    final fichas = await _db
        .customSelect(
          'SELECT COUNT(DISTINCT te.treino_id) AS n FROM treino_exercicios te '
          'JOIN treinos t ON t.id = te.treino_id '
          'WHERE te.exercicio_id = ? AND te.deleted_at IS NULL '
          'AND t.deleted_at IS NULL',
          variables: [Variable(id)],
          readsFrom: {_db.treinoExercicios, _db.treinos},
        )
        .getSingle();
    final sessoes = await _db
        .customSelect(
          'SELECT COUNT(DISTINCT sessao_id) AS n FROM series_realizadas '
          'WHERE exercicio_id = ? AND deleted_at IS NULL',
          variables: [Variable(id)],
          readsFrom: {_db.seriesRealizadas},
        )
        .getSingle();
    return (fichas: fichas.read<int>('n'), sessoes: sessoes.read<int>('n'));
  }

  /// Melhor série (maior carga) de cada uma das últimas sessões finalizadas.
  Stream<List<RegistroCarga>> watchEvolucao(String id, {int limite = 6}) {
    return _db
        .customSelect(
          'SELECT s.data_hora AS data, sr.carga_kg AS carga, '
          'sr.repeticoes AS reps '
          'FROM series_realizadas sr '
          'JOIN sessoes_treino s ON s.id = sr.sessao_id '
          'WHERE sr.exercicio_id = ? AND sr.deleted_at IS NULL '
          'AND s.deleted_at IS NULL AND s.fim IS NOT NULL '
          'AND sr.carga_kg IS NOT NULL AND sr.repeticoes IS NOT NULL '
          'ORDER BY s.data_hora DESC, sr.carga_kg DESC',
          variables: [Variable(id)],
          readsFrom: {_db.seriesRealizadas, _db.sessoesTreino},
        )
        .watch()
        .map((linhas) {
          final porSessao = <String, RegistroCarga>{};
          for (final l in linhas) {
            final data = l.read<String>('data');
            porSessao.putIfAbsent(
              data,
              () => RegistroCarga(
                data: DateTime.parse(data).toLocal(),
                cargaKg: l.read<double>('carga'),
                repeticoes: l.read<int>('reps'),
              ),
            );
          }
          return porSessao.values.take(limite).toList();
        });
  }
}
