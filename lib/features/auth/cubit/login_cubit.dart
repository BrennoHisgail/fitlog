import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/database/app_database.dart';
import '../data/auth_repository.dart';
import 'auth_cubit.dart';

sealed class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInicial extends LoginState {
  const LoginInicial();
}

class LoginEnviando extends LoginState {
  const LoginEnviando();
}

class LoginErro extends LoginState {
  const LoginErro(this.mensagem);
  final String mensagem;

  @override
  List<Object?> get props => [mensagem];
}

/// O convidado tem treinos locais e está entrando numa conta existente:
/// a tela precisa confirmar que eles serão descartados.
class LoginConfirmarDescarte extends LoginState {
  const LoginConfirmarDescarte();
}

class LoginSucesso extends LoginState {
  const LoginSucesso();
}

/// Estado do formulário de login / criação de conta.
class LoginCubit extends Cubit<LoginState> {
  LoginCubit({
    required AuthRepository repository,
    required AppDatabase database,
    required AuthCubit authCubit,
  }) : _repo = repository,
       _db = database,
       _auth = authCubit,
       super(const LoginInicial());

  final AuthRepository _repo;
  final AppDatabase _db;
  final AuthCubit _auth;

  /// Entra numa conta existente. Os dados locais do convidado não são
  /// juntados à conta: são descartados (depois de confirmação).
  Future<void> entrar({
    required String email,
    required String senha,
    bool descartarConvidado = false,
  }) async {
    if (!_validar(email, senha)) return;
    if (!descartarConvidado && await _db.temDadosDeUsuario()) {
      emit(const LoginConfirmarDescarte());
      return;
    }
    emit(const LoginEnviando());
    try {
      await _repo.entrar(email: email.trim(), senha: senha);
      // Só apaga depois do login dar certo (senha errada não perde nada).
      await _db.limparTudo();
      _auth.atualizarSessao();
      emit(const LoginSucesso());
    } on AuthFalha catch (e) {
      emit(LoginErro(e.mensagem));
    }
  }

  /// Cria uma conta. Se o usuário era convidado, os dados dele vão junto.
  Future<void> criarConta({
    required String email,
    required String senha,
  }) async {
    if (!_validar(email, senha)) return;
    emit(const LoginEnviando());
    try {
      await _repo.criarConta(email: email.trim(), senha: senha);
      await _db.removerConfig('modo_convidado');
      _auth.atualizarSessao();
      emit(const LoginSucesso());
    } on AuthFalha catch (e) {
      emit(LoginErro(e.mensagem));
    }
  }

  bool _validar(String email, String senha) {
    if (!email.contains('@') || email.trim().length < 5) {
      emit(const LoginErro('Informe um e-mail válido.'));
      return false;
    }
    if (senha.length < 6) {
      emit(const LoginErro('A senha precisa ter pelo menos 6 caracteres.'));
      return false;
    }
    return true;
  }
}
