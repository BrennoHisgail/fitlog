import 'dart:io';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fitlog/core/database/app_database.dart';
import 'package:fitlog/core/sync/remote_gateway.dart';
import 'package:fitlog/core/sync/sync_service.dart';
import 'package:flutter_test/flutter_test.dart';

/// Servidor falso que imita o Supabase + o trigger do schema.sql.
class FakeRemote implements RemoteGateway {
  @override
  bool autenticado = true;

  @override
  String? usuarioId = 'u1';

  final fotos = <String, Uint8List>{};

  @override
  Future<void> enviarFoto(String caminho, Uint8List bytes) async =>
      fotos[caminho] = bytes;

  @override
  Future<String> urlFoto(String caminho) async => 'https://fake/$caminho';

  final dados = <String, Map<String, Map<String, dynamic>>>{};
  String? falharNaTabela;
  void Function(String tabela)? aoReceber;
  int _relogio = 0;

  String _carimbo() => DateTime.utc(
    2026,
  ).add(Duration(microseconds: ++_relogio)).toIso8601String();

  Map<String, Map<String, dynamic>> tabela(String t) =>
      dados.putIfAbsent(t, () => {});

  /// Simula uma alteração feita em outro aparelho.
  void gravarDeOutroAparelho(String t, Map<String, dynamic> linha) =>
      tabela(t)[linha['id'] as String] = {
        ...linha,
        'user_id': 'u1',
        'server_updated_at': _carimbo(),
      };

  @override
  Future<void> upsert(String t, List<Map<String, dynamic>> linhas) async {
    if (t == falharNaTabela) throw const SyncFalha('Sem conexão.');
    aoReceber?.call(t);
    for (final l in linhas) {
      final atual = tabela(t)[l['id']];
      if (atual != null &&
          DateTime.parse(
            l['updated_at'] as String,
          ).isBefore(DateTime.parse(atual['updated_at'] as String))) {
        continue; // trigger: versão do servidor é mais nova
      }
      gravarDeOutroAparelho(t, l);
    }
  }

  @override
  Future<List<Map<String, dynamic>>> buscarAlteracoes(
    String t, {
    required String desde,
    required int limite,
  }) async {
    final limiteData = DateTime.parse(desde);
    final linhas =
        tabela(t).values
            .where(
              (l) => DateTime.parse(
                l['server_updated_at'] as String,
              ).isAfter(limiteData),
            )
            .toList()
          ..sort(
            (a, b) => (a['server_updated_at'] as String).compareTo(
              b['server_updated_at'] as String,
            ),
          );
    return linhas.take(limite).toList();
  }
}

void main() {
  late AppDatabase db;
  late FakeRemote remote;
  late SyncService sync;

  final ontem = DateTime.utc(2026, 11, 18, 10);
  final hoje = DateTime.utc(2026, 11, 19, 10);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    remote = FakeRemote();
    sync = SyncService(database: db, remote: remote);
  });

  tearDown(() => db.close());

  Future<void> criarTreinoLocal({
    String id = 't1',
    String nome = 'Treino A',
    DateTime? em,
  }) => db
      .into(db.treinos)
      .insert(
        TreinosCompanion.insert(
          id: id,
          updatedAt: em ?? hoje,
          nome: nome,
          ativo: const Value(false),
        ),
      );

  Future<TreinoData> treinoLocal(String id) =>
      (db.select(db.treinos)..where((t) => t.id.equals(id))).getSingle();

  Map<String, dynamic> treinoRemoto({
    String id = 't1',
    String nome = 'Treino A',
    required DateTime em,
  }) => {
    'id': id,
    'nome': nome,
    'objetivo': null,
    'dia_semana': 3,
    'ativo': true,
    'updated_at': em.toIso8601String(),
    'deleted_at': null,
  };

  test('envia pendentes e marca como sincronizado', () async {
    await criarTreinoLocal();

    final r = await sync.sincronizar();

    expect(r.enviados, 1);
    final noServidor = remote.tabela('treinos')['t1']!;
    expect(noServidor['nome'], 'Treino A');
    expect(noServidor['ativo'], false, reason: 'booleano vira true/false');
    expect(noServidor.containsKey('sync_status'), isFalse);
    expect(noServidor['updated_at'], hoje.toIso8601String());
    expect((await treinoLocal('t1')).syncStatus, SyncStatus.synced);
  });

  test('foto_local nunca vai para o servidor', () async {
    await db
        .into(db.exercicios)
        .insert(
          ExerciciosCompanion.insert(
            id: 'e1',
            updatedAt: hoje,
            nome: 'Supino',
            grupoMuscular: 'Peito',
            equipamento: 'Barra',
            fotoLocal: const Value('/data/foto.jpg'),
          ),
        );
    await sync.sincronizar();
    expect(
      remote.tabela('exercicios')['e1']!.containsKey('foto_local'),
      isFalse,
    );
  });

  test('baixa o que mudou em outro aparelho, uma vez só', () async {
    remote.gravarDeOutroAparelho('treinos', treinoRemoto(em: ontem));

    expect((await sync.sincronizar()).recebidos, 1);
    final t = await treinoLocal('t1');
    expect(t.ativo, isTrue);
    expect(t.diaSemana, 3);
    expect(t.syncStatus, SyncStatus.synced);

    expect(
      (await sync.sincronizar()).recebidos,
      0,
      reason: 'só baixa o que mudou desde a última vez',
    );
  });

  test('conflito: alteração local mais nova vence', () async {
    remote.gravarDeOutroAparelho(
      'treinos',
      treinoRemoto(nome: 'Versão servidor', em: ontem),
    );
    await criarTreinoLocal(nome: 'Versão local', em: hoje);

    await sync.sincronizar();

    expect((await treinoLocal('t1')).nome, 'Versão local');
    expect(remote.tabela('treinos')['t1']!['nome'], 'Versão local');
  });

  test('conflito: alteração do servidor mais nova vence', () async {
    await criarTreinoLocal(nome: 'Versão local', em: ontem);
    remote.gravarDeOutroAparelho(
      'treinos',
      treinoRemoto(nome: 'Versão servidor', em: hoje),
    );

    await sync.sincronizar();

    expect((await treinoLocal('t1')).nome, 'Versão servidor');
    expect(remote.tabela('treinos')['t1']!['nome'], 'Versão servidor');
  });

  test('queda de conexão no meio deixa o resto pendente', () async {
    await criarTreinoLocal();
    await db
        .into(db.academias)
        .insert(
          AcademiasCompanion.insert(
            id: 'a1',
            updatedAt: hoje,
            nome: 'Academia Centro',
          ),
        );
    remote.falharNaTabela = 'academias';

    await expectLater(sync.sincronizar(), throwsA(isA<SyncFalha>()));

    expect((await treinoLocal('t1')).syncStatus, SyncStatus.synced);
    expect(await db.temPendencias(), isTrue);

    remote.falharNaTabela = null;
    await sync.sincronizar();
    expect(await db.temPendencias(), isFalse);
  });

  test('registro editado durante o envio continua pendente', () async {
    await criarTreinoLocal();
    remote.aoReceber = (t) async {
      await (db.update(db.treinos)..where((x) => x.id.equals('t1'))).write(
        TreinosCompanion(
          nome: const Value('Editado'),
          updatedAt: Value(hoje.add(const Duration(minutes: 1))),
        ),
      );
    };

    await sync.sincronizar();

    expect((await treinoLocal('t1')).syncStatus, isNot(SyncStatus.synced));
  });

  test('foto local é mantida quando o exercício vem do servidor', () async {
    await db
        .into(db.exercicios)
        .insert(
          ExerciciosCompanion.insert(
            id: 'e1',
            updatedAt: ontem,
            nome: 'Supino',
            grupoMuscular: 'Peito',
            equipamento: 'Barra',
            fotoLocal: const Value('/data/foto.jpg'),
            syncStatus: const Value(SyncStatus.synced),
          ),
        );
    remote.gravarDeOutroAparelho('exercicios', {
      'id': 'e1',
      'nome': 'Supino reto',
      'grupo_muscular': 'Peito',
      'equipamento': 'Barra',
      'ajustes': 'Banco no 3',
      'foto_url': 'u1/e1.jpg',
      'updated_at': hoje.toIso8601String(),
      'deleted_at': null,
    });

    await sync.sincronizar();

    final e = await db.select(db.exercicios).getSingle();
    expect(e.nome, 'Supino reto');
    expect(e.fotoLocal, '/data/foto.jpg');
    expect(e.fotoUrl, 'u1/e1.jpg');
  });

  test('contador de pendências acompanha envio', () async {
    final valores = <int>[];
    final sub = db.watchQuantidadePendencias().listen(valores.add);
    await pumpEventQueue();
    await criarTreinoLocal();
    await pumpEventQueue();
    await sync.sincronizar();
    await pumpEventQueue();
    await sub.cancel();
    expect(valores.first, 0);
    expect(valores, contains(1));
    expect(valores.last, 0);
  });

  test('foto tirada no aparelho sobe ao Storage e preenche foto_url', () async {
    final pasta = await Directory.systemTemp.createTemp('fitlog');
    final foto = File('${pasta.path}/e1.jpg')..writeAsBytesSync([1, 2, 3]);
    await db
        .into(db.exercicios)
        .insert(
          ExerciciosCompanion.insert(
            id: 'e1',
            updatedAt: hoje,
            nome: 'Supino',
            grupoMuscular: 'Peito',
            equipamento: 'Barra',
            fotoLocal: Value(foto.path),
          ),
        );

    await sync.sincronizar();

    expect(remote.fotos['u1/e1.jpg'], [1, 2, 3]);
    expect(remote.tabela('exercicios')['e1']!['foto_url'], 'u1/e1.jpg');
    final e = await db.select(db.exercicios).getSingle();
    expect(e.fotoUrl, 'u1/e1.jpg');
    expect(e.syncStatus, SyncStatus.synced);
    await pasta.delete(recursive: true);
  });

  test('sem sessão não sincroniza', () async {
    remote.autenticado = false;
    expect(sync.podeSincronizar, isFalse);
    await expectLater(sync.sincronizar(), throwsA(isA<SyncFalha>()));
  });
}
