import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/database/app_database.dart';
import '../../exercicio/data/catalogo.dart';
import '../data/auth_repository.dart';
import 'auth_state.dart';

export 'auth_state.dart';

/// Guarda quem está usando o app: ninguém, convidado ou conta.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required AuthRepository repository, required AppDatabase database})
    : _repo = repository,
      _db = database,
      super(const AuthVerificando());

  static const _chaveConvidado = 'modo_convidado';

  final AuthRepository _repo;
  final AppDatabase _db;

  Future<void> iniciar() async {
    final usuario = _repo.usuarioAtual;
    if (usuario != null) {
      emit(AuthAtivo(modo: usuario.modo, email: usuario.email));
    } else if (await _db.lerConfig(_chaveConvidado) == '1') {
      emit(const AuthAtivo(modo: ModoUsuario.convidadoLocal));
    } else {
      emit(const AuthSemSessao());
    }
  }

  Future<void> continuarSemConta() async {
    await _db.salvarConfig(_chaveConvidado, '1');
    await criarCatalogoInicialSeVazio(_db);
    emit(const AuthAtivo(modo: ModoUsuario.convidadoLocal));
    await vincularConvidado();
  }

  /// Convidado local + internet = cria o usuário anônimo no Supabase,
  /// para os dados passarem a sincronizar. Sem rede, tenta de novo depois.
  Future<void> vincularConvidado() async {
    final atual = state;
    if (atual is! AuthAtivo || atual.modo != ModoUsuario.convidadoLocal) return;
    if (!_repo.disponivel) return;
    try {
      await _repo.entrarAnonimo();
      atualizarSessao();
    } on AuthFalha {
      // Provavelmente sem internet: continua como convidado local.
    }
  }

  /// Chamado depois de login ou criação de conta bem-sucedidos.
  void atualizarSessao() {
    final usuario = _repo.usuarioAtual;
    if (usuario == null) return;
    emit(AuthAtivo(modo: usuario.modo, email: usuario.email));
  }

  /// Logout: encerra a sessão e apaga os dados locais
  /// (eles continuam no Supabase).
  Future<void> sair() async {
    await _repo.sair();
    await _db.limparTudo();
    emit(const AuthSemSessao());
  }
}
