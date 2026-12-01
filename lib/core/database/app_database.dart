import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables.dart';

export 'tables.dart';

part 'app_database.g.dart';

/// Banco local (SQLite via Drift). É a fonte da verdade do app:
/// as telas leem sempre daqui, com ou sem internet.
@DriftDatabase(
  tables: [
    Exercicios,
    Treinos,
    TreinoExercicios,
    Academias,
    SessoesTreino,
    SeriesRealizadas,
    Configs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'fitlog',
              // No navegador o SQLite roda em WebAssembly (arquivos em web/).
              web: DriftWebOptions(
                sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                driftWorker: Uri.parse('drift_worker.js'),
              ),
            ),
      );

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// Ordem em que as tabelas devem ser enviadas ao servidor
  /// (pais antes dos filhos, por causa das chaves estrangeiras).
  List<TableInfo<Table, dynamic>> get tabelasSincronizaveis => [
    exercicios,
    treinos,
    academias,
    treinoExercicios,
    sessoesTreino,
    seriesRealizadas,
  ];

  Future<String?> lerConfig(String chave) async {
    final row = await (select(
      configs,
    )..where((c) => c.chave.equals(chave))).getSingleOrNull();
    return row?.valor;
  }

  Future<void> salvarConfig(String chave, String valor) => into(
    configs,
  ).insertOnConflictUpdate(ConfigsCompanion.insert(chave: chave, valor: valor));

  Future<void> removerConfig(String chave) =>
      (delete(configs)..where((c) => c.chave.equals(chave))).go();

  /// Existe alguma alteração ainda não enviada ao servidor?
  Future<bool> temPendencias() async {
    for (final tabela in tabelasSincronizaveis) {
      final row = await customSelect(
        'SELECT EXISTS(SELECT 1 FROM ${tabela.actualTableName} '
        "WHERE sync_status <> 'synced') AS existe",
        readsFrom: {tabela},
      ).getSingle();
      if (row.read<bool>('existe')) return true;
    }
    return false;
  }

  /// Quantidade de registros ainda não enviados, atualizada a cada mudança.
  Stream<int> watchQuantidadePendencias() {
    final soma = tabelasSincronizaveis
        .map(
          (t) =>
              '(SELECT COUNT(*) FROM ${t.actualTableName} '
              "WHERE sync_status <> 'synced')",
        )
        .join(' + ');
    return customSelect(
      'SELECT $soma AS total',
      readsFrom: tabelasSincronizaveis.toSet(),
    ).watchSingle().map((row) => row.read<int>('total'));
  }

  /// O usuário criou algo próprio (ficha, academia ou sessão)?
  /// Usado para avisar antes de descartar os dados do convidado.
  Future<bool> temDadosDeUsuario() async {
    for (final TableInfo<Table, dynamic> tabela in [
      treinos,
      academias,
      sessoesTreino,
    ]) {
      final row = await customSelect(
        'SELECT EXISTS(SELECT 1 FROM ${tabela.actualTableName} '
        'WHERE deleted_at IS NULL) AS existe',
        readsFrom: {tabela},
      ).getSingle();
      if (row.read<bool>('existe')) return true;
    }
    return false;
  }

  /// Apaga todos os dados locais (usado no logout).
  Future<void> limparTudo() => transaction(() async {
    for (final tabela in tabelasSincronizaveis.reversed) {
      await delete(tabela).go();
    }
    await delete(configs).go();
  });
}
