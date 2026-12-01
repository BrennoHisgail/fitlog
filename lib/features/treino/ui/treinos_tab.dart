import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/ui/crud_view.dart';
import '../../../core/ui/formato.dart';
import '../cubit/treino_cubit.dart';
import '../data/treino_repository.dart';
import 'ficha_detalhe_page.dart';
import 'ficha_form_page.dart';

/// Aba Treinos: [cabecalho] (card do treino de hoje) + lista de fichas.
class TreinosTab extends StatelessWidget {
  const TreinosTab({super.key, this.cabecalho});

  final Widget? cabecalho;

  void _novaFicha(BuildContext context) => Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (_) => const FichaFormPage()));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'nova-ficha',
        onPressed: () => _novaFicha(context),
        icon: const Icon(Icons.add),
        label: const Text('Nova ficha'),
      ),
      body: CrudView<TreinoCubit, Ficha>(
        iconeVazio: Icons.list_alt,
        tituloVazio: 'Nenhuma ficha ainda',
        mensagemVazio:
            'Monte sua primeira ficha de treino com os exercícios, séries e '
            'repetições.',
        acaoVazio: 'Criar ficha',
        onAcaoVazio: () => _novaFicha(context),
        builder: (context, fichas) => ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
          children: [
            ?cabecalho,
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 16, 4, 10),
              child: Text(
                'Suas fichas',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            for (final f in fichas) ...[
              CardFicha(ficha: f),
              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}

class CardFicha extends StatelessWidget {
  const CardFicha({super.key, required this.ficha});

  final Ficha ficha;

  @override
  Widget build(BuildContext context) {
    final t = ficha.treino;
    final hoje = t.diaSemana == DateTime.now().weekday;
    final n = ficha.itens.length;
    final detalhes = [
      ?t.objetivo,
      '$n ${n == 1 ? 'exercício' : 'exercícios'}',
    ].join(' · ');
    return Opacity(
      opacity: t.ativo ? 1 : 0.6,
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => FichaDetalhePage(id: t.id))),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: hoje && t.ativo
                        ? AppCores.laranjaSuave
                        : AppCores.cinzaClaro,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    t.diaSemana == null ? '—' : siglaDia(t.diaSemana!),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              t.nome,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          if (!t.ativo) ...[
                            const SizedBox(width: 8),
                            const Text(
                              'INATIVA',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: AppCores.textoSecundario,
                              ),
                            ),
                          ],
                        ],
                      ),
                      Text(
                        detalhes,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: AppCores.textoSecundario),
                      ),
                    ],
                  ),
                ),
                if (ficha.pendente) const IconePendente(),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
