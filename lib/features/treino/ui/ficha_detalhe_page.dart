import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/ui/crud_view.dart';
import '../../../core/ui/formato.dart';
import '../../exercicio/ui/exercicio_detalhe_page.dart';
import '../../exercicio/ui/foto_exercicio.dart';
import '../../sessao/ui/iniciar_sessao.dart';
import '../cubit/treino_cubit.dart';
import '../data/treino_repository.dart';
import 'ficha_form_page.dart';

class FichaDetalhePage extends StatelessWidget {
  const FichaDetalhePage({super.key, required this.id});

  final String id;

  Future<void> _remover(BuildContext context, Ficha f) async {
    final cubit = context.read<TreinoCubit>();
    final sessoes = await cubit.contarSessoes(f.treino.id);
    if (!context.mounted) return;
    final ok = await confirmarRemocao(
      context,
      titulo: 'Remover "${f.treino.nome}"?',
      mensagem: sessoes == 0
          ? 'A ficha será removida.'
          : 'Esta ficha tem $sessoes '
                '${sessoes == 1 ? 'sessão' : 'sessões'} no histórico. '
                'Elas serão mantidas.',
    );
    if (ok && await cubit.remover(f.treino.id) && context.mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TreinoCubit, CrudState<Ficha>>(
      builder: (context, _) {
        final f = context.read<TreinoCubit>().porId(id);
        if (f == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const EstadoMensagem(
              icone: Icons.list_alt,
              titulo: 'Ficha não encontrada',
              mensagem: 'Ela pode ter sido removida.',
            ),
          );
        }
        final t = f.treino;
        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                tooltip: 'Editar',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => FichaFormPage(ficha: f)),
                ),
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                tooltip: 'Remover',
                onPressed: () => _remover(context, f),
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
          bottomNavigationBar: !t.ativo || f.itens.isEmpty
              ? null
              : SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: FilledButton.icon(
                      onPressed: () => iniciarSessao(context, f),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Iniciar treino'),
                    ),
                  ),
                ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            children: [
              Text(t.nome, style: Theme.of(context).textTheme.headlineMedium),
              if (t.objetivo != null)
                Text(
                  t.objetivo!,
                  style: const TextStyle(
                    fontSize: 18,
                    color: AppCores.textoSecundario,
                  ),
                ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: [
                  Chip(
                    label: Text(
                      t.diaSemana == null
                          ? 'Sem dia fixo'
                          : diasSemanaCompletos[t.diaSemana! - 1],
                    ),
                  ),
                  if (!t.ativo) const Chip(label: Text('Inativa')),
                ],
              ),
              const SizedBox(height: 12),
              for (final (i, item) in f.itens.indexed)
                Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    contentPadding: const EdgeInsets.fromLTRB(10, 6, 14, 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    leading: FotoExercicio(
                      fotoLocal: item.exercicio.fotoLocal,
                      fotoUrl: item.exercicio.fotoUrl,
                      altura: 52,
                      largura: 52,
                      raio: 14,
                      iconeVazio: 20,
                    ),
                    title: Text(
                      '${i + 1}. ${item.exercicio.nome}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(item.exercicio.grupoMuscular),
                    trailing: Text(
                      '${item.item.series} × ${item.item.repeticoes}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            ExercicioDetalhePage(id: item.exercicio.id),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
