import 'package:drift/drift.dart';
import 'package:equatable/equatable.dart';

import '../../../core/database/app_database.dart';
import '../../../core/sync/sync_utils.dart';

/// Um exercício dentro da ficha, com o planejado (séries × repetições).
class ItemFicha extends Equatable {
  const ItemFicha({required this.item, required this.exercicio});

  final TreinoExercicioData item;
  final ExercicioData exercicio;

  @override
  List<Object?> get props => [item, exercicio];
}

/// Ficha de treino com os exercícios em ordem.
class Ficha extends Equatable {
  const Ficha({required this.treino, required this.itens});

  final TreinoData treino;
  final List<ItemFicha> itens;

  bool get pendente =>
      treino.syncStatus != SyncStatus.synced ||
      itens.any((i) => i.item.syncStatus != SyncStatus.synced);

  @override
  List<Object?> get props => [treino, itens];
}

/// Item como está no formulário (id nulo = acabou de ser adicionado).
class ItemEdicao {
  ItemEdicao({
    this.id,
    required this.exercicio,
    required this.series,
    required this.repeticoes,
  });

  final String? id;
  final ExercicioData exercicio;
  int series;
  int repeticoes;
}

class TreinoRepository {
  TreinoRepository(this._db);

  final AppDatabase _db;

  /// Fichas não removidas, cada uma com seus exercícios em ordem.
  Stream<List<Ficha>> watchFichas() {
    final t = _db.treinos;
    final te = _db.treinoExercicios;
    final e = _db.exercicios;
    final query =
        _db.select(t).join([
            leftOuterJoin(
              te,
              te.treinoId.equalsExp(t.id) & te.deletedAt.isNull(),
            ),
            leftOuterJoin(e, e.id.equalsExp(te.exercicioId)),
          ])
          ..where(t.deletedAt.isNull())
          ..orderBy([
            OrderingTerm.desc(t.ativo),
            OrderingTerm.asc(t.nome.lower()),
            OrderingTerm.asc(te.ordem),
          ]);

    return query.watch().map((linhas) {
      final fichas = <String, (TreinoData, List<ItemFicha>)>{};
      for (final l in linhas) {
        final treino = l.readTable(t);
        final entrada = fichas.putIfAbsent(treino.id, () => (treino, []));
        final item = l.readTableOrNull(te);
        final exercicio = l.readTableOrNull(e);
        if (item != null && exercicio != null) {
          entrada.$2.add(ItemFicha(item: item, exercicio: exercicio));
        }
      }
      return [
        for (final (treino, itens) in fichas.values)
          Ficha(treino: treino, itens: itens),
      ];
    });
  }

  Future<String> salvar({
    String? id,
    required String nome,
    String? objetivo,
    int? diaSemana,
    required bool ativo,
    required List<ItemEdicao> itens,
  }) => _db.transaction(() async {
    final agora = agoraUtc();
    final treinoId = id ?? novoId();

    if (id == null) {
      await _db
          .into(_db.treinos)
          .insert(
            TreinosCompanion.insert(
              id: treinoId,
              updatedAt: agora,
              nome: nome,
              objetivo: Value(objetivo),
              diaSemana: Value(diaSemana),
              ativo: Value(ativo),
            ),
          );
    } else {
      await (_db.update(_db.treinos)..where((t) => t.id.equals(id))).write(
        TreinosCompanion(
          nome: Value(nome),
          objetivo: Value(objetivo),
          diaSemana: Value(diaSemana),
          ativo: Value(ativo),
          updatedAt: Value(agora),
          syncStatus: const Value(SyncStatus.pendingUpdate),
        ),
      );
    }

    final atuais = {
      for (final te
          in await (_db.select(_db.treinoExercicios)..where(
                (te) => te.treinoId.equals(treinoId) & te.deletedAt.isNull(),
              ))
              .get())
        te.id: te,
    };
    final mantidos = itens.map((i) => i.id).whereType<String>().toSet();

    // Itens tirados da ficha: exclusão lógica.
    for (final removido in atuais.keys.where((k) => !mantidos.contains(k))) {
      await (_db.update(
        _db.treinoExercicios,
      )..where((te) => te.id.equals(removido))).write(
        TreinoExerciciosCompanion(
          deletedAt: Value(agora),
          updatedAt: Value(agora),
          syncStatus: const Value(SyncStatus.pendingDelete),
        ),
      );
    }

    for (var ordem = 0; ordem < itens.length; ordem++) {
      final i = itens[ordem];
      final atual = i.id == null ? null : atuais[i.id];
      if (atual == null) {
        await _db
            .into(_db.treinoExercicios)
            .insert(
              TreinoExerciciosCompanion.insert(
                id: novoId(),
                updatedAt: agora,
                treinoId: treinoId,
                exercicioId: i.exercicio.id,
                ordem: ordem,
                series: i.series,
                repeticoes: i.repeticoes,
              ),
            );
      } else if (atual.ordem != ordem ||
          atual.series != i.series ||
          atual.repeticoes != i.repeticoes) {
        // Só marca para enviar o que realmente mudou.
        await (_db.update(
          _db.treinoExercicios,
        )..where((te) => te.id.equals(atual.id))).write(
          TreinoExerciciosCompanion(
            ordem: Value(ordem),
            series: Value(i.series),
            repeticoes: Value(i.repeticoes),
            updatedAt: Value(agora),
            syncStatus: const Value(SyncStatus.pendingUpdate),
          ),
        );
      }
    }
    return treinoId;
  });

  /// Exclusão lógica: as sessões feitas com a ficha continuam no histórico.
  Future<void> remover(String id) =>
      (_db.update(_db.treinos)..where((t) => t.id.equals(id))).write(
        TreinosCompanion(
          deletedAt: Value(agoraUtc()),
          updatedAt: Value(agoraUtc()),
          syncStatus: const Value(SyncStatus.pendingDelete),
        ),
      );

  Future<int> contarSessoes(String treinoId) async {
    final total = _db.sessoesTreino.id.count();
    final query = _db.selectOnly(_db.sessoesTreino)
      ..addColumns([total])
      ..where(
        _db.sessoesTreino.treinoId.equals(treinoId) &
            _db.sessoesTreino.deletedAt.isNull(),
      );
    return (await query.getSingle()).read(total) ?? 0;
  }
}
