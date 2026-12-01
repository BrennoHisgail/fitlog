import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/ui/formato.dart';
import '../../treino/cubit/treino_cubit.dart';
import '../../treino/data/treino_repository.dart';
import '../cubit/sessao_cubit.dart';
import '../data/sessao_repository.dart';
import 'iniciar_sessao.dart';

/// Topo da aba Treinos: data, saudação e o card principal:
/// "Continuar treino" (sessão em andamento) ou "Treino de hoje".
class HojeCard extends StatelessWidget {
  const HojeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final ativa = context.watch<SessaoAtivaCubit>().state;
    context.watch<TreinoCubit>();
    final ficha = context.read<TreinoCubit>().fichaDoDia(
      DateTime.now().weekday,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 14),
          child: Text(
            formatarDataLonga(DateTime.now()),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppCores.textoSecundario,
            ),
          ),
        ),
        if (ativa != null)
          _CardEmAndamento(ativa: ativa)
        else if (ficha != null)
          _CardHoje(ficha: ficha)
        else
          const _SemTreinoHoje(),
      ],
    );
  }
}

class _CardHoje extends StatelessWidget {
  const _CardHoje({required this.ficha});

  final Ficha ficha;

  @override
  Widget build(BuildContext context) {
    final n = ficha.itens.length;
    final series = ficha.itens.fold(0, (t, i) => t + i.item.series);
    return _CardLaranja(
      rotulo: 'TREINO DE HOJE',
      titulo: ficha.treino.nome,
      subtitulo: ficha.treino.objetivo,
      etiquetas: [
        '$n ${n == 1 ? 'exercício' : 'exercícios'}',
        '$series séries',
      ],
      acao: 'Iniciar treino',
      icone: Icons.play_arrow_rounded,
      onAcao: () => iniciarSessao(context, ficha),
    );
  }
}

class _CardEmAndamento extends StatelessWidget {
  const _CardEmAndamento({required this.ativa});

  final SessaoAtiva ativa;

  @override
  Widget build(BuildContext context) {
    final inicio = ativa.sessao.dataHora.toLocal();
    return _CardLaranja(
      rotulo: 'TREINO EM ANDAMENTO',
      titulo: ativa.treinoNome,
      subtitulo: 'Começou às ${formatarHora(inicio)}',
      etiquetas: const [],
      acao: 'Continuar treino',
      icone: Icons.arrow_forward_rounded,
      onAcao: () => abrirRegistro(context, ativa.sessao.id),
    );
  }
}

/// Card de destaque do protótipo: laranja com texto branco só grande e em
/// negrito; textos pequenos ficam escuros (contraste).
class _CardLaranja extends StatelessWidget {
  const _CardLaranja({
    required this.rotulo,
    required this.titulo,
    required this.subtitulo,
    required this.etiquetas,
    required this.acao,
    required this.icone,
    required this.onAcao,
  });

  final String rotulo;
  final String titulo;
  final String? subtitulo;
  final List<String> etiquetas;
  final String acao;
  final IconData icone;
  final VoidCallback onAcao;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppCores.laranja,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            rotulo,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
              color: AppCores.texto,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            titulo,
            style: const TextStyle(
              fontSize: 36,
              height: 1.05,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
              color: Colors.white,
            ),
          ),
          if (subtitulo != null)
            Text(
              subtitulo!,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          if (etiquetas.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final e in etiquetas)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      e,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppCores.texto,
                      ),
                    ),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 18),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppCores.texto,
              foregroundColor: Colors.white,
            ),
            onPressed: onAcao,
            icon: Icon(icone),
            label: Text(acao),
          ),
        ],
      ),
    );
  }
}

class _SemTreinoHoje extends StatelessWidget {
  const _SemTreinoHoje();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppCores.card,
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Row(
        children: [
          Icon(Icons.event_available_outlined),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Nenhuma ficha marcada para hoje. Escolha uma abaixo para '
              'treinar.',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
