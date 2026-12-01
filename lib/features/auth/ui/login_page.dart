import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/database/app_database.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/login_cubit.dart';
import '../data/auth_repository.dart';

enum ModoLogin { entrar, criarConta }

class LoginPage extends StatelessWidget {
  const LoginPage({super.key, required this.modo});

  final ModoLogin modo;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(
        repository: context.read<AuthRepository>(),
        database: context.read<AppDatabase>(),
        authCubit: context.read<AuthCubit>(),
      ),
      child: _LoginView(modo: modo),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView({required this.modo});

  final ModoLogin modo;

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _email = TextEditingController();
  final _senha = TextEditingController();
  bool _senhaVisivel = false;

  bool get _criando => widget.modo == ModoLogin.criarConta;

  @override
  void dispose() {
    _email.dispose();
    _senha.dispose();
    super.dispose();
  }

  void _enviar({bool descartar = false}) {
    FocusScope.of(context).unfocus();
    final cubit = context.read<LoginCubit>();
    if (_criando) {
      cubit.criarConta(email: _email.text, senha: _senha.text);
    } else {
      cubit.entrar(
        email: _email.text,
        senha: _senha.text,
        descartarConvidado: descartar,
      );
    }
  }

  Future<void> _confirmarDescarte() async {
    final descartar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Descartar treinos do convidado?'),
        content: const Text(
          'Você tem treinos como convidado. Ao entrar em uma conta existente '
          'eles serão descartados. Para mantê-los, use "Criar conta".',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Descartar e entrar'),
          ),
        ],
      ),
    );
    if (descartar == true) _enviar(descartar: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_criando ? 'Criar conta' : 'Entrar')),
      body: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          switch (state) {
            case LoginSucesso():
              Navigator.of(context).popUntil((route) => route.isFirst);
            case LoginConfirmarDescarte():
              _confirmarDescarte();
            default:
          }
        },
        builder: (context, state) {
          final enviando = state is LoginEnviando;
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              TextField(
                controller: _email,
                enabled: !enviando,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                decoration: const InputDecoration(
                  labelText: 'E-mail',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _senha,
                enabled: !enviando,
                obscureText: !_senhaVisivel,
                autofillHints: [
                  _criando ? AutofillHints.newPassword : AutofillHints.password,
                ],
                onSubmitted: (_) => _enviar(),
                decoration: InputDecoration(
                  labelText: 'Senha',
                  helperText: _criando ? 'Mínimo de 6 caracteres' : null,
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _senhaVisivel ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () =>
                        setState(() => _senhaVisivel = !_senhaVisivel),
                  ),
                ),
              ),
              if (state is LoginErro) ...[
                const SizedBox(height: 16),
                Text(
                  state.mensagem,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
              const SizedBox(height: 24),
              FilledButton(
                onPressed: enviando ? null : _enviar,
                child: enviando
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(_criando ? 'Criar conta' : 'Entrar'),
              ),
            ],
          );
        },
      ),
    );
  }
}
