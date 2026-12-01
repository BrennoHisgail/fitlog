import 'package:equatable/equatable.dart';

import '../data/auth_repository.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Lendo a sessão salva na abertura do app.
class AuthVerificando extends AuthState {
  const AuthVerificando();
}

/// Ninguém logado e o usuário ainda não escolheu "continuar sem conta".
class AuthSemSessao extends AuthState {
  const AuthSemSessao();
}

class AuthAtivo extends AuthState {
  const AuthAtivo({required this.modo, this.email});

  final ModoUsuario modo;
  final String? email;

  bool get convidado => modo != ModoUsuario.conta;

  @override
  List<Object?> get props => [modo, email];
}
