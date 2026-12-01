import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/localizacao/localizacao_service.dart';
import '../../../core/sync/sync_utils.dart';

/// Leitura e gravação de academias no banco local.
/// Toda gravação fica pendente para a sincronização enviar depois.
class AcademiaRepository {
  AcademiaRepository(this._db);

  final AppDatabase _db;

  Stream<List<AcademiaData>> watchTodas() =>
      (_db.select(_db.academias)
            ..where((a) => a.deletedAt.isNull())
            ..orderBy([(a) => OrderingTerm.asc(a.nome.lower())]))
          .watch();

  Future<void> salvar({
    String? id,
    required String nome,
    String? endereco,
    double? latitude,
    double? longitude,
  }) async {
    final agora = agoraUtc();
    if (id == null) {
      await _db
          .into(_db.academias)
          .insert(
            AcademiasCompanion.insert(
              id: novoId(),
              updatedAt: agora,
              nome: nome,
              endereco: Value(endereco),
              latitude: Value(latitude),
              longitude: Value(longitude),
            ),
          );
    } else {
      await (_db.update(_db.academias)..where((a) => a.id.equals(id))).write(
        AcademiasCompanion(
          nome: Value(nome),
          endereco: Value(endereco),
          latitude: Value(latitude),
          longitude: Value(longitude),
          updatedAt: Value(agora),
          syncStatus: const Value(SyncStatus.pendingUpdate),
        ),
      );
    }
  }

  /// Exclusão lógica: as sessões feitas nela continuam no histórico.
  Future<void> remover(String id) =>
      (_db.update(_db.academias)..where((a) => a.id.equals(id))).write(
        AcademiasCompanion(
          deletedAt: Value(agoraUtc()),
          updatedAt: Value(agoraUtc()),
          syncStatus: const Value(SyncStatus.pendingDelete),
        ),
      );

  Future<int> contarSessoes(String academiaId) async {
    final total = _db.sessoesTreino.id.count();
    final query = _db.selectOnly(_db.sessoesTreino)
      ..addColumns([total])
      ..where(
        _db.sessoesTreino.academiaId.equals(academiaId) &
            _db.sessoesTreino.deletedAt.isNull(),
      );
    return (await query.getSingle()).read(total) ?? 0;
  }

  /// Academia cadastrada mais próxima de [posicao], se estiver a até [raio]
  /// metros. Usada para sugerir onde a sessão está acontecendo.
  Future<AcademiaData?> maisProxima(
    Coordenada posicao, {
    double raio = 500,
  }) async {
    final academias =
        await (_db.select(_db.academias)..where(
              (a) =>
                  a.deletedAt.isNull() &
                  a.latitude.isNotNull() &
                  a.longitude.isNotNull(),
            ))
            .get();
    AcademiaData? melhor;
    var menor = double.infinity;
    for (final a in academias) {
      final d = LocalizacaoService.distancia(posicao, (
        latitude: a.latitude!,
        longitude: a.longitude!,
      ));
      if (d < menor) {
        menor = d;
        melhor = a;
      }
    }
    return menor <= raio ? melhor : null;
  }
}
