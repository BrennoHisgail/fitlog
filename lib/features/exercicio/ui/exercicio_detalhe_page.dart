import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/ui/crud_view.dart';
import '../../../core/ui/formato.dart';
import '../cubit/exercicio_cubit.dart';
import '../data/exercicio_repository.dart';
import 'exercicio_form_page.dart';
import 'foto_exercicio.dart';

/// Detalhe: foto grande da máquina, ajustes e evolução da carga.
class ExercicioDetalhePage extends StatelessWidget {
  const ExercicioDetalhePage({super.key, required this.id});

  final String id;

  Future<void> _remover(BuildContext context, ExercicioData e) async {
    final cubit = context.read<ExercicioCubit>();
    final usos = await cubit.contarUsos(e.id);
    if (!context.mounted) return;
    final partes = [
      if (usos.fichas > 0)
        'Ele sairá de ${usos.fichas} ${usos.fichas == 1 ? 'ficha' : 'fichas'}.',
      if (usos.sessoes > 0) 'As séries já registradas continuam no histórico.',
    ];
    final ok = await confirmarRemocao(
      context,
      titulo: 'Remover "${e.nome}"?',
      mensagem: partes.isEmpty
          ? 'O exercício será removido do catálogo.'
          : partes.join(' '),
    );
    if (ok && await cubit.remover(e.id) && context.mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExercicioCubit, CrudState<ExercicioData>>(
      builder: (context, _) {
        final e = context.read<ExercicioCubit>().porId(id);
        if (e == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const EstadoMensagem(
              icone: Icons.fitness_center,
              titulo: 'Exercício não encontrado',
              mensagem: 'Ele pode ter sido removido.',
            ),
          );
        }
        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 320,
                pinned: true,
                backgroundColor: AppCores.fundo,
                actions: [
                  IconButton.filledTonal(
                    tooltip: 'Remover',
                    style: IconButton.styleFrom(backgroundColor: Colors.white),
                    onPressed: () => _remover(context, e),
                    icon: const Icon(Icons.delete_outline),
                  ),
                  const SizedBox(width: 8),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: FotoExercicio(
                    fotoLocal: e.fotoLocal,
                    fotoUrl: e.fotoUrl,
                    raio: 0,
                    iconeVazio: 56,
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                sliver: SliverList.list(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            e.nome,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 44),
                          ),
                          onPressed: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => ExercicioFormPage(exercicio: e),
                            ),
                          ),
                          child: const Text('Editar'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        Chip(label: Text(e.grupoMuscular)),
                        Chip(label: Text(e.equipamento)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _Ajustes(ajustes: e.ajustes),
                    const SizedBox(height: 16),
                    _Evolucao(id: e.id),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Ajustes extends StatelessWidget {
  const _Ajustes({required this.ajustes});

  final String? ajustes;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppCores.laranjaSuave,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'AJUSTES DA MÁQUINA',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            ajustes ?? 'Nenhum ajuste anotado. Toque em Editar para anotar.',
            style: TextStyle(
              fontSize: 16,
              height: 1.4,
              fontWeight: FontWeight.w600,
              color: ajustes == null ? AppCores.textoSecundario : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _Evolucao extends StatelessWidget {
  const _Evolucao({required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<RegistroCarga>>(
      stream: context.read<ExercicioCubit>().evolucao(id),
      builder: (context, snap) {
        final registros = snap.data ?? const [];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Evolução da carga',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                if (registros.isEmpty)
                  const Text(
                    'Aparece aqui depois do primeiro treino com este exercício.',
                    style: TextStyle(color: AppCores.textoSecundario),
                  )
                else
                  for (final r in registros)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              formatarDataCurta(r.data),
                              style: const TextStyle(
                                color: AppCores.textoSecundario,
                              ),
                            ),
                          ),
                          Text(
                            '${formatarKg(r.cargaKg)} kg × ${r.repeticoes}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
              ],
            ),
          ),
        );
      },
    );
  }
}
