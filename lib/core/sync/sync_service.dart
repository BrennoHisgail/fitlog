import 'dart:io';

import 'package:drift/drift.dart';

import '../database/app_database.dart';
import 'remote_gateway.dart';

class ResultadoSync {
  const ResultadoSync({required this.enviados, required this.recebidos});
  final int enviados;
  final int recebidos;
}

/// Envia ao Supabase o que mudou no aparelho e baixa o que mudou no servidor.
///
/// 1. **Envio**: todo registro com `sync_status` pendente vai num upsert,
///    tabela por tabela, pais antes dos filhos. A remoção também é um envio,
///    porque a exclusão é lógica (`deleted_at`).
/// 2. **Recebimento**: baixa só o que tem `server_updated_at` depois da última
///    sincronização (guardada em `Configs`).
/// 3. **Conflito**: vence o `updated_at` mais recente. No servidor quem garante
///    isso é um trigger; aqui, uma alteração local mais nova não é sobrescrita.
///
/// Se a conexão cair no meio, o que não foi confirmado continua pendente e
/// vai na próxima tentativa.
class SyncService {
  SyncService({required AppDatabase database, required RemoteGateway remote})
    : _db = database,
      _servidor = remote;

  final AppDatabase _db;
  final RemoteGateway _servidor;

  static const limitePagina = 500;

  /// Colunas que só existem no aparelho.
  static const _colunasLocais = {'sync_status', 'foto_local'};

  /// Colunas que só existem no servidor.
  static const _colunasRemotas = {'user_id', 'server_updated_at'};

  bool get podeSincronizar => _servidor.autenticado;

  Future<ResultadoSync> sincronizar() async {
    if (!podeSincronizar) {
      throw const SyncFalha('Sem sessão no servidor.');
    }
    var enviados = await _enviar();
    // Fotos vão depois dos dados; cada foto enviada atualiza o foto_url do
    // exercício, que precisa ser enviado de novo.
    if (await _enviarFotos() > 0) enviados += await _enviar();
    final recebidos = await _receber();
    return ResultadoSync(enviados: enviados, recebidos: recebidos);
  }

  // ---------------------------------------------------------------- envio

  Future<int> _enviar() async {
    var total = 0;
    for (final tabela in _db.tabelasSincronizaveis) {
      final nome = tabela.actualTableName;
      final linhas = await _db
          .customSelect(
            "SELECT * FROM $nome WHERE sync_status <> 'synced'",
            readsFrom: {tabela},
          )
          .get();
      if (linhas.isEmpty) continue;

      await _servidor.upsert(nome, [
        for (final l in linhas) _paraRemoto(tabela, l.data),
      ]);

      // Só marca como sincronizado se não mudou enquanto era enviado.
      await _db.transaction(() async {
        for (final l in linhas) {
          await _db.customUpdate(
            "UPDATE $nome SET sync_status = 'synced' "
            'WHERE id = ? AND updated_at = ?',
            variables: [
              Variable<String>(l.data['id'] as String),
              Variable<String>(l.data['updated_at'] as String),
            ],
            updates: {tabela},
          );
        }
      });
      total += linhas.length;
    }
    return total;
  }

  /// Envia ao Storage as fotos tiradas no aparelho que ainda não subiram
  /// (`foto_local` preenchido e `foto_url` vazio).
  Future<int> _enviarFotos() async {
    final usuario = _servidor.usuarioId;
    if (usuario == null) return 0;
    final pendentes =
        await (_db.select(_db.exercicios)..where(
              (e) =>
                  e.fotoLocal.isNotNull() &
                  e.fotoUrl.isNull() &
                  e.deletedAt.isNull(),
            ))
            .get();
    var total = 0;
    for (final e in pendentes) {
      final arquivo = File(e.fotoLocal!);
      if (!await arquivo.exists()) continue;
      final caminho = '$usuario/${e.id}.jpg';
      await _servidor.enviarFoto(caminho, await arquivo.readAsBytes());
      await (_db.update(
            _db.exercicios,
          )..where((x) => x.id.equals(e.id) & x.fotoLocal.equals(e.fotoLocal!)))
          .write(
            ExerciciosCompanion(
              fotoUrl: Value(caminho),
              updatedAt: Value(DateTime.now().toUtc()),
              syncStatus: const Value(SyncStatus.pendingUpdate),
            ),
          );
      total++;
    }
    return total;
  }

  Map<String, dynamic> _paraRemoto(
    TableInfo<Table, dynamic> tabela,
    Map<String, Object?> local,
  ) {
    final remoto = <String, dynamic>{};
    for (final coluna in tabela.$columns) {
      final nome = coluna.name;
      if (_colunasLocais.contains(nome)) continue;
      final valor = local[nome];
      remoto[nome] = switch (coluna.type) {
        // SQLite guarda booleano como 0/1; o Postgres quer true/false.
        DriftSqlType.bool when valor != null => valor == 1 || valor == true,
        DriftSqlType.dateTime when valor != null => _dataUtc(valor),
        _ => valor,
      };
    }
    return remoto;
  }

  // ----------------------------------------------------------- recebimento

  Future<int> _receber() async {
    var total = 0;
    for (final tabela in _db.tabelasSincronizaveis) {
      final nome = tabela.actualTableName;
      final chave = 'pull_$nome';
      var desde = await _db.lerConfig(chave) ?? '1970-01-01T00:00:00Z';

      while (true) {
        final pagina = await _servidor.buscarAlteracoes(
          nome,
          desde: desde,
          limite: limitePagina,
        );
        if (pagina.isEmpty) break;

        await _db.transaction(() async {
          for (final remoto in pagina) {
            if (await _aplicar(tabela, remoto)) total++;
          }
          desde = pagina.last['server_updated_at'] as String;
          await _db.salvarConfig(chave, desde);
        });
        if (pagina.length < limitePagina) break;
      }
    }
    return total;
  }

  /// Grava no banco local uma linha vinda do servidor. Retorna `false` quando
  /// a versão local é mais nova e ainda não foi enviada (ela vence).
  Future<bool> _aplicar(
    TableInfo<Table, dynamic> tabela,
    Map<String, dynamic> remoto,
  ) async {
    final nome = tabela.actualTableName;
    final id = remoto['id'] as String;
    final local = await _db
        .customSelect(
          'SELECT * FROM $nome WHERE id = ?',
          variables: [Variable<String>(id)],
          readsFrom: {tabela},
        )
        .getSingleOrNull();

    if (local != null && local.data['sync_status'] != 'synced') {
      final localEm = DateTime.parse(local.data['updated_at'] as String);
      final remotoEm = DateTime.parse(remoto['updated_at'] as String);
      if (localEm.isAfter(remotoEm)) return false;
    }

    final colunas = <String>[];
    final valores = <Variable>[];
    for (final coluna in tabela.$columns) {
      final c = coluna.name;
      if (_colunasRemotas.contains(c)) continue;
      colunas.add(c);
      final Object? valor = switch (c) {
        'sync_status' => 'synced',
        // A foto local é deste aparelho: nunca vem do servidor.
        'foto_local' => local?.data['foto_local'],
        _ => switch (coluna.type) {
          DriftSqlType.bool when remoto[c] != null =>
            (remoto[c] as bool) ? 1 : 0,
          DriftSqlType.dateTime when remoto[c] != null => _dataUtc(
            remoto[c] as Object,
          ),
          DriftSqlType.double when remoto[c] is num =>
            (remoto[c] as num).toDouble(),
          _ => remoto[c],
        },
      };
      valores.add(Variable<Object>(valor));
    }

    // customInsert com `updates` avisa as telas (Streams do Drift) da mudança.
    await _db.customInsert(
      'INSERT INTO $nome (${colunas.join(', ')}) '
      'VALUES (${List.filled(colunas.length, '?').join(', ')}) '
      'ON CONFLICT(id) DO UPDATE SET '
      '${colunas.where((c) => c != 'id').map((c) => '$c = excluded.$c').join(', ')}',
      variables: valores,
      updates: {tabela},
    );
    return true;
  }

  /// Normaliza qualquer data (com ou sem fuso) para ISO-8601 em UTC.
  static String _dataUtc(Object valor) =>
      DateTime.parse(valor.toString()).toUtc().toIso8601String();
}
