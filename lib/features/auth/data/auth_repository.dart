import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

enum ModoUsuario {
  /// Usa o app sem conta e ainda não falou com o servidor (só dados locais).
  convidadoLocal,

  /// Convidado que já ganhou um usuário anônimo no Supabase (já sincroniza).
  convidadoAnonimo,

  /// Conta com e-mail e senha.
  conta,
}

class Usuario {
  const Usuario({required this.modo, this.id, this.email});

  final ModoUsuario modo;
  final String? id;
  final String? email;
}

/// Erro de autenticação com mensagem pronta para mostrar ao usuário.
class AuthFalha implements Exception {
  const AuthFalha(this.mensagem);
  final String mensagem;

  @override
  String toString() => mensagem;
}

abstract class AuthRepository {
  /// `false` quando o app foi compilado sem as chaves do Supabase.
  bool get disponivel;

  /// Sessão salva no aparelho (funciona offline). Nulo se não há sessão.
  Usuario? get usuarioAtual;

  Future<void> entrarAnonimo();
  Future<void> entrar({required String email, required String senha});

  /// Se a sessão atual é anônima, converte em conta mantendo o mesmo usuário.
  Future<void> criarConta({required String email, required String senha});

  Future<void> sair();
}

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository({required this.disponivel});

  @override
  final bool disponivel;

  GoTrueClient get _auth => Supabase.instance.client.auth;

  @override
  Usuario? get usuarioAtual {
    if (!disponivel) return null;
    final user = _auth.currentUser;
    if (user == null) return null;
    return Usuario(
      id: user.id,
      email: user.email,
      modo: user.isAnonymous ? ModoUsuario.convidadoAnonimo : ModoUsuario.conta,
    );
  }

  @override
  Future<void> entrarAnonimo() => _executar(() => _auth.signInAnonymously());

  @override
  Future<void> entrar({required String email, required String senha}) =>
      _executar(() => _auth.signInWithPassword(email: email, password: senha));

  @override
  Future<void> criarConta({required String email, required String senha}) =>
      _executar(() async {
        final user = _auth.currentUser;
        if (user != null && user.isAnonymous) {
          // O Supabase exige o e-mail primeiro e a senha depois.
          await _auth.updateUser(UserAttributes(email: email));
          await _auth.updateUser(UserAttributes(password: senha));
        } else {
          await _auth.signUp(email: email, password: senha);
        }
      });

  @override
  Future<void> sair() async {
    if (!disponivel) return;
    try {
      await _auth.signOut();
    } catch (_) {
      // Sem internet o servidor não é avisado, mas a sessão local é apagada
      // do mesmo jeito.
    }
  }

  Future<void> _executar(Future<void> Function() acao) async {
    if (!disponivel) {
      throw const AuthFalha('Servidor não configurado neste aparelho.');
    }
    try {
      await acao();
    } on AuthException catch (e) {
      throw AuthFalha(_traduzir(e));
    } on SocketException {
      throw const AuthFalha('Sem conexão com a internet.');
    }
  }

  String _traduzir(AuthException e) {
    if (e is AuthRetryableFetchException) return 'Sem conexão com a internet.';
    if (e is AuthWeakPasswordException) {
      return 'Senha fraca: use pelo menos 6 caracteres.';
    }
    switch (e.code) {
      case 'invalid_credentials':
        return 'E-mail ou senha incorretos.';
      case 'user_already_exists':
      case 'email_exists':
        return 'Já existe uma conta com este e-mail.';
      case 'email_address_invalid':
      case 'validation_failed':
        return 'E-mail inválido.';
      case 'anonymous_provider_disabled':
        return 'Login anônimo desativado no Supabase.';
      case 'over_request_rate_limit':
      case 'over_email_send_rate_limit':
        return 'Muitas tentativas. Aguarde um pouco e tente de novo.';
    }
    return 'Não foi possível concluir: ${e.message}';
  }
}
