import 'package:flutter/material.dart';

import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/ui/crud_view.dart';
import '../cubit/exercicio_cubit.dart';
import '../data/catalogo.dart';
import 'exercicio_detalhe_page.dart';
import 'exercicio_form_page.dart';
import 'foto_exercicio.dart';

/// Catálogo de exercícios com busca e filtro por grupo muscular.
class ExerciciosTab extends StatefulWidget {
  const ExerciciosTab({super.key});

  @override
  State<ExerciciosTab> createState() => _ExerciciosTabState();
}

class _ExerciciosTabState extends State<ExerciciosTab> {
  String _busca = '';
  String? _grupo;

  List<ExercicioData> _filtrar(List<ExercicioData> todos) {
    final termo = _busca.trim().toLowerCase();
    return todos
        .where(
          (e) =>
              (_grupo == null || e.grupoMuscular == _grupo) &&
              (termo.isEmpty || e.nome.toLowerCase().contains(termo)),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'novo-exercicio',
        onPressed: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const ExercicioFormPage())),
        icon: const Icon(Icons.add),
        label: const Text('Novo exercício'),
      ),
      body: CrudView<ExercicioCubit, ExercicioData>(
        iconeVazio: Icons.fitness_center,
        tituloVazio: 'Nenhum exercício',
        mensagemVazio:
            'Cadastre os exercícios que você faz, com a foto da máquina '
            'e os ajustes que você usa.',
        acaoVazio: 'Cadastrar exercício',
        onAcaoVazio: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const ExercicioFormPage())),
        builder: (context, todos) {
          final lista = _filtrar(todos);
          return CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                  child: TextField(
                    onChanged: (v) => setState(() => _busca = v),
                    decoration: const InputDecoration(
                      hintText: 'Buscar exercício',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 48,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      for (final g in [null, ...gruposMusculares])
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(g ?? 'Todos'),
                            selected: _grupo == g,
                            showCheckmark: false,
                            selectedColor: AppCores.texto,
                            labelStyle: TextStyle(
                              color: _grupo == g
                                  ? Colors.white
                                  : AppCores.texto,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) => setState(() => _grupo = g),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              if (lista.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: EstadoMensagem(
                    icone: Icons.search_off,
                    titulo: 'Nada encontrado',
                    mensagem: 'Tente outro nome ou grupo muscular.',
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                  sliver: SliverList.separated(
                    itemCount: lista.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, i) => _ItemExercicio(lista[i]),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _ItemExercicio extends StatelessWidget {
  const _ItemExercicio(this.e);

  final ExercicioData e;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => ExercicioDetalhePage(id: e.id)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              FotoExercicio(
                fotoLocal: e.fotoLocal,
                fotoUrl: e.fotoUrl,
                altura: 56,
                largura: 56,
                raio: 14,
                iconeVazio: 22,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      e.nome,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${e.grupoMuscular} · ${e.equipamento}',
                      style: const TextStyle(color: AppCores.textoSecundario),
                    ),
                  ],
                ),
              ),
              if (e.syncStatus != SyncStatus.synced) const IconePendente(),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
