import 'package:drift/native.dart';
import 'package:fitlog/core/database/app_database.dart';
import 'package:fitlog/features/auth/cubit/auth_cubit.dart';
import 'package:fitlog/features/auth/cubit/login_cubit.dart';
import 'package:fitlog/features/auth/data/auth_repository.dart';
import 'package:flutter_test/flutter_test.dart';

/// Simula o Supabase em memória.
class FakeAuthRepository implements AuthRepository {
  @override
  bool disponivel = true;
  bool online = true;
  Usuario? _usuario;
  final contas = <String, String>{'ana@teste.com': '123456'};

  @override
  Usuario? get usuarioAtual => _usuario;

  void _exigirRede() {
    if (!online) throw const AuthFalha('Sem conexão com a internet.');
  }

  @override
  Future<void> entrarAnonimo() async {
    _exigirRede();
    _usuario = const Usuario(id: 'anon', modo: ModoUsuario.convidadoAnonimo);
  }

  @override
  Future<void> entrar({required String email, required String senha}) async {
    _exigirRede();
    if (contas[email] != senha) {
      throw const AuthFalha('E-mail ou senha incorretos.');
    }
    _usuario = Usuario(id: email, email: email, modo: ModoUsuario.conta);
  }

  @override
  Future<void> criarConta({
    required String email,
    required String senha,
  }) async {
    _exigirRede();
    if (contas.containsKey(email)) {
      throw const AuthFalha('Já existe uma conta com este e-mail.');
    }
    contas[email] = senha;
    _usuario = Usuario(
      id: _usuario?.id ?? email, // anônimo mantém o mesmo id
      email: email,
      modo: ModoUsuario.conta,
    );
  }

  @override
  Future<void> sair() async => _usuario = null;
}

void main() {
  late AppDatabase db;
  late FakeAuthRepository repo;
  late AuthCubit auth;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = FakeAuthRepository();
    auth = AuthCubit(repository: repo, database: db);
  });

  tearDown(() async {
    await auth.close();
    await db.close();
  });

  Future<void> criarTreinoLocal() => db
      .into(db.treinos)
      .insert(
        TreinosCompanion.insert(id: 't1', updatedAt: DateTime.now(), nome: 'A'),
      );

  group('AuthCubit', () {
    test('sem sessão e sem escolha mostra boas-vindas', () async {
      await auth.iniciar();
      expect(auth.state, const AuthSemSessao());
    });

    test(
      'convidado offline fica local e vira anônimo quando a rede volta',
      () async {
        repo.online = false;
        await auth.continuarSemConta();
        expect(auth.state, const AuthAtivo(modo: ModoUsuario.convidadoLocal));

        repo.online = true;
        await auth.vincularConvidado();
        expect(auth.state, const AuthAtivo(modo: ModoUsuario.convidadoAnonimo));
      },
    );

    test('escolha de convidado sobrevive a reabrir o app', () async {
      repo.online = false;
      await auth.continuarSemConta();
      final reaberto = AuthCubit(repository: repo, database: db);
      await reaberto.iniciar();
      expect(reaberto.state, const AuthAtivo(modo: ModoUsuario.convidadoLocal));
      await reaberto.close();
    });

    test('sair apaga os dados locais', () async {
      await repo.entrar(email: 'ana@teste.com', senha: '123456');
      await auth.iniciar();
      await criarTreinoLocal();
      await auth.sair();
      expect(auth.state, const AuthSemSessao());
      expect(await db.select(db.treinos).get(), isEmpty);
    });
  });

  group('LoginCubit', () {
    late LoginCubit login;

    setUp(() {
      login = LoginCubit(repository: repo, database: db, authCubit: auth);
    });

    tearDown(() => login.close());

    test('valida e-mail e senha antes de chamar o servidor', () async {
      await login.entrar(email: 'x', senha: '123456');
      expect(login.state, isA<LoginErro>());
      await login.entrar(email: 'ana@teste.com', senha: '123');
      expect(login.state, isA<LoginErro>());
    });

    test('senha errada mostra erro e não apaga dados', () async {
      await login.entrar(
        email: 'ana@teste.com',
        senha: 'errada',
        descartarConvidado: true,
      );
      expect(login.state, const LoginErro('E-mail ou senha incorretos.'));
    });

    test('convidado com treinos precisa confirmar o descarte', () async {
      await criarTreinoLocal();
      await login.entrar(email: 'ana@teste.com', senha: '123456');
      expect(login.state, const LoginConfirmarDescarte());
      expect(auth.state, const AuthVerificando()); // ainda não entrou

      await login.entrar(
        email: 'ana@teste.com',
        senha: '123456',
        descartarConvidado: true,
      );
      expect(login.state, const LoginSucesso());
      expect(
        auth.state,
        const AuthAtivo(modo: ModoUsuario.conta, email: 'ana@teste.com'),
      );
      expect(await db.select(db.treinos).get(), isEmpty);
    });

    test('convidado anônimo cria conta e mantém os dados', () async {
      await auth.continuarSemConta(); // online: vira anônimo
      await criarTreinoLocal();
      await login.criarConta(email: 'novo@teste.com', senha: '123456');

      expect(login.state, const LoginSucesso());
      expect(repo.usuarioAtual!.id, 'anon');
      expect(
        auth.state,
        const AuthAtivo(modo: ModoUsuario.conta, email: 'novo@teste.com'),
      );
      expect(await db.select(db.treinos).get(), hasLength(1));
      expect(await db.lerConfig('modo_convidado'), isNull);
    });
  });
}
