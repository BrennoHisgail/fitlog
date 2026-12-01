import 'dart:io';
import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

/// Erro de sincronização com mensagem pronta para mostrar ao usuário.
class SyncFalha implements Exception {
  const SyncFalha(this.mensagem);
  final String mensagem;

  @override
  String toString() => mensagem;
}

/// O que a sincronização precisa do servidor. Fica atrás de uma interface
/// para os testes usarem um servidor falso em memória.
abstract class RemoteGateway {
  /// Existe sessão (conta ou convidado anônimo)?
  bool get autenticado;

  /// Id do usuário logado (pasta das fotos no Storage).
  String? get usuarioId;

  /// Envia (ou substitui) uma foto no bucket privado `fotos`.
  Future<void> enviarFoto(String caminho, Uint8List bytes);

  /// Link temporário para exibir uma foto que não está no aparelho.
  Future<String> urlFoto(String caminho);

  /// Insere ou atualiza as linhas pelo `id`.
  Future<void> upsert(String tabela, List<Map<String, dynamic>> linhas);

  /// Linhas com `server_updated_at` depois de [desde], da mais antiga para a
  /// mais nova.
  Future<List<Map<String, dynamic>>> buscarAlteracoes(
    String tabela, {
    required String desde,
    required int limite,
  });
}

class SupabaseRemoteGateway implements RemoteGateway {
  SupabaseRemoteGateway({required this.disponivel});

  final bool disponivel;

  SupabaseClient get _client => Supabase.instance.client;

  @override
  bool get autenticado => disponivel && _client.auth.currentUser != null;

  @override
  String? get usuarioId => disponivel ? _client.auth.currentUser?.id : null;

  @override
  Future<void> enviarFoto(String caminho, Uint8List bytes) => _executar(
    () => _client.storage
        .from('fotos')
        .uploadBinary(
          caminho,
          bytes,
          fileOptions: const FileOptions(
            contentType: 'image/jpeg',
            upsert: true,
          ),
        ),
  );

  @override
  Future<String> urlFoto(String caminho) => _executar(
    () => _client.storage.from('fotos').createSignedUrl(caminho, 60 * 60),
  );

  @override
  Future<void> upsert(String tabela, List<Map<String, dynamic>> linhas) =>
      _executar(() => _client.from(tabela).upsert(linhas, onConflict: 'id'));

  @override
  Future<List<Map<String, dynamic>>> buscarAlteracoes(
    String tabela, {
    required String desde,
    required int limite,
  }) => _executar(
    () => _client
        .from(tabela)
        .select()
        .gt('server_updated_at', desde)
        .order('server_updated_at')
        .limit(limite),
  );

  Future<T> _executar<T>(Future<T> Function() acao) async {
    try {
      return await acao();
    } on SocketException {
      throw const SyncFalha('Sem conexão com a internet.');
    } on PostgrestException catch (e) {
      throw SyncFalha('O servidor recusou a sincronização: ${e.message}');
    } on StorageException catch (e) {
      throw SyncFalha('Falha ao enviar foto: ${e.message}');
    } on AuthException {
      throw const SyncFalha('Sessão expirada. Entre novamente.');
    } catch (e) {
      if (e.toString().contains('ClientException')) {
        throw const SyncFalha('Sem conexão com a internet.');
      }
      rethrow;
    }
  }
}
