import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/conexao/conexao_cubit.dart';
import '../../../core/database/app_database.dart';
import '../../../core/sync/sync_cubit.dart';
import '../../auth/data/auth_repository.dart';
import '../../academia/ui/academias_tab.dart';
import '../../auth/cubit/auth_cubit.dart';
import '../../exercicio/ui/exercicios_tab.dart';
import '../../sessao/ui/historico_tab.dart';
import '../../sessao/ui/hoje_card.dart';
import '../../treino/ui/treinos_tab.dart';
import '../../auth/ui/login_page.dart';
import '../../../core/theme/app_theme.dart';

/// Tela principal com as abas do app.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _aba = 0;

  static const _abas = [
    (icone: Icons.list_alt, titulo: 'Treinos'),
    (icone: Icons.history, titulo: 'Histórico'),
    (icone: Icons.fitness_center, titulo: 'Exercícios'),
    (icone: Icons.place, titulo: 'Academias'),
  ];

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthCubit>().state;
    final convidado = auth is AuthAtivo && auth.convidado;

    return Scaffold(
      appBar: AppBar(
        title: Text(_abas[_aba].titulo),
        actions: [
          const _IndicadorSync(),
          PopupMenuButton<String>(
            onSelected: (opcao) => switch (opcao) {
              'criar' => _criarConta(context),
              _ => _sair(context),
            },
            itemBuilder: (context) => [
              if (convidado)
                const PopupMenuItem(value: 'criar', child: Text('Criar conta')),
              const PopupMenuItem(value: 'sair', child: Text('Sair')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          if (convidado)
            _AvisoConvidado(onCriarConta: () => _criarConta(context)),
          Expanded(
            child: IndexedStack(
              index: _aba,
              children: const [
                TreinosTab(cabecalho: HojeCard()),
                HistoricoTab(),
                ExerciciosTab(),
                AcademiasTab(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _aba,
        onDestinationSelected: (i) => setState(() => _aba = i),
        destinations: [
          for (final aba in _abas)
            NavigationDestination(icon: Icon(aba.icone), label: aba.titulo),
        ],
      ),
    );
  }

  void _criarConta(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const LoginPage(modo: ModoLogin.criarConta),
      ),
    );
  }

  Future<void> _sair(BuildContext context) async {
    final authCubit = context.read<AuthCubit>();
    final pendente = await context.read<AppDatabase>().temPendencias();
    if (!context.mounted) return;

    final sair = await showDialog<bool>(
      context: context,
      builder: (context) => pendente
          ? AlertDialog(
              title: const Text('Alterações não enviadas'),
              content: const Text(
                'Algumas alterações ainda não foram enviadas para a nuvem. '
                'Conecte-se à internet para sincronizar antes de sair.',
              ),
              actions: [
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Sair e perder alterações'),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Ok'),
                ),
              ],
            )
          : AlertDialog(
              title: const Text('Sair?'),
              content: const Text(
                'Seus dados continuam salvos na nuvem e voltam quando você entrar de novo.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancelar'),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Sair'),
                ),
              ],
            ),
    );
    if (sair == true) await authCubit.sair();
  }
}

class _AvisoConvidado extends StatelessWidget {
  const _AvisoConvidado({required this.onCriarConta});

  final VoidCallback onCriarConta;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      padding: const EdgeInsets.fromLTRB(16, 6, 6, 6),
      decoration: BoxDecoration(
        color: AppCores.laranjaSuave,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.cloud_off_outlined, size: 20),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              'Crie uma conta para não perder seus dados.',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          TextButton(onPressed: onCriarConta, child: const Text('Criar conta')),
        ],
      ),
    );
  }
}

/// Chip no topo: offline, sincronizando, pendências, erro ou sincronizado.
/// Tocar nele força uma sincronização.
class _IndicadorSync extends StatelessWidget {
  const _IndicadorSync();

  @override
  Widget build(BuildContext context) {
    final conexao = context.watch<ConexaoCubit>().state;
    final sync = context.watch<SyncCubit>().state;
    final auth = context.watch<AuthCubit>().state;
    final soLocal =
        auth is AuthAtivo && auth.modo == ModoUsuario.convidadoLocal;

    final (IconData icone, String texto, Color cor) = switch (sync) {
      _ when conexao == ConexaoStatus.offline => (
        Icons.cloud_off_outlined,
        'Offline',
        AppCores.textoSecundario,
      ),
      _ when soLocal => (
        Icons.phone_android,
        'Só no aparelho',
        AppCores.textoSecundario,
      ),
      SyncState(etapa: EtapaSync.sincronizando) => (
        Icons.sync,
        'Sincronizando',
        AppCores.textoSecundario,
      ),
      SyncState(etapa: EtapaSync.erro) => (
        Icons.sync_problem,
        'Erro ao sincronizar',
        AppCores.erro,
      ),
      SyncState(pendentes: > 0) => (
        Icons.cloud_upload_outlined,
        'Aguardando envio',
        AppCores.laranjaTexto,
      ),
      _ => (Icons.cloud_done_outlined, 'Sincronizado', AppCores.sucesso),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Tooltip(
        message: sync.erro ?? texto,
        child: ActionChip(
          avatar: sync.etapa == EtapaSync.sincronizando
              ? const SizedBox.square(
                  dimension: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Icon(icone, size: 18, color: cor),
          label: Text(texto, style: TextStyle(color: cor, fontSize: 12)),
          onPressed: () => context.read<SyncCubit>().sincronizar(),
        ),
      ),
    );
  }
}
