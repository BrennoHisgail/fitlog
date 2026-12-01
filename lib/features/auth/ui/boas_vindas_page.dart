import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_theme.dart';
import '../cubit/auth_cubit.dart';
import 'login_page.dart';

/// Primeira tela: entrar, criar conta ou usar sem conta.
class BoasVindasPage extends StatelessWidget {
  const BoasVindasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(flex: 2),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppCores.laranja,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Icon(
                    Icons.fitness_center,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'FitLog',
                style: theme.textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Seus treinos, a foto e os ajustes de cada máquina. '
                'Funciona até sem internet.',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppCores.textoSecundario,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
              const Spacer(flex: 3),
              FilledButton(
                onPressed: () => _abrir(context, ModoLogin.entrar),
                child: const Text('Entrar'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => _abrir(context, ModoLogin.criarConta),
                child: const Text('Criar conta'),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => context.read<AuthCubit>().continuarSemConta(),
                child: const Text('Continuar sem conta'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _abrir(BuildContext context, ModoLogin modo) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => LoginPage(modo: modo)));
  }
}
