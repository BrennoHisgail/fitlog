import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/ui/crud_view.dart';
import '../../../core/ui/formato.dart';
import '../cubit/sessao_cubit.dart';
import '../data/sessao_repository.dart';
import 'sessao_detalhe_page.dart';

/// Histórico de sessões, agrupado por semana.
class HistoricoTab extends StatelessWidget {
  const HistoricoTab({super.key});

  static DateTime _inicioSemana(DateTime d) {
    final dia = DateTime(d.year, d.month, d.day);
    return dia.subtract(Duration(days: dia.weekday - 1));
  }

  static String _tituloSemana(DateTime inicio) {
    final esta = _inicioSemana(DateTime.now());
    if (inicio == esta) return 'ESTA SEMANA';
    if (inicio == esta.subtract(const Duration(days: 7))) {
      return 'SEMANA PASSADA';
    }
    return 'SEMANA DE ${inicio.day} ${mesCurto(inicio)}';
  }

  @override
  Widget build(BuildContext context) {
    return CrudView<SessaoCubit, SessaoResumo>(
      iconeVazio: Icons.history,
      tituloVazio: 'Nenhum treino registrado',
      mensagemVazio:
          'Quando você finalizar um treino, ele aparece aqui com as séries, '
          'cargas e a academia.',
      builder: (context, sessoes) {
        final semanas = <DateTime, List<SessaoResumo>>{};
        for (final s in sessoes) {
          semanas
              .putIfAbsent(_inicioSemana(s.sessao.dataHora.toLocal()), () => [])
              .add(s);
        }
        return ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          children: [
            for (final MapEntry(key: inicio, value: lista)
                in semanas.entries) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _tituloSemana(inicio),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                          color: AppCores.textoSecundario,
                        ),
                      ),
                    ),
                    Text(
                      '${lista.length} '
                      '${lista.length == 1 ? 'treino' : 'treinos'} · '
                      '${formatarDuracao(lista.fold(0, (t, s) => t + (s.sessao.duracaoMinutos ?? 0)))}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppCores.textoSecundario,
                      ),
                    ),
                  ],
                ),
              ),
              for (final s in lista) ...[
                _CardSessao(resumo: s),
                const SizedBox(height: 10),
              ],
            ],
          ],
        );
      },
    );
  }
}

class _CardSessao extends StatelessWidget {
  const _CardSessao({required this.resumo});

  final SessaoResumo resumo;

  @override
  Widget build(BuildContext context) {
    final s = resumo.sessao;
    final data = s.dataHora.toLocal();
    final hoje = DateTime.now();
    final ehHoje =
        data.year == hoje.year &&
        data.month == hoje.month &&
        data.day == hoje.day;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => SessaoDetalhePage(sessaoId: s.id)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: ehHoje
                          ? AppCores.laranjaSuave
                          : AppCores.cinzaClaro,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${data.day}',
                          style: const TextStyle(
                            fontSize: 18,
                            height: 1,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          mesCurto(data),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          resumo.treinoNome,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          [
                            '${diasSemanaCompletos[data.weekday - 1]}, '
                                '${formatarHora(data)}',
                            ?resumo.academiaNome,
                          ].join(' · '),
                          style: const TextStyle(
                            color: AppCores.textoSecundario,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (s.duracaoMinutos != null)
                    _Etiqueta(formatarDuracao(s.duracaoMinutos!)),
                  _Etiqueta(
                    '${resumo.series} ${resumo.series == 1 ? 'série' : 'séries'}',
                  ),
                  if (resumo.volumeKg > 0)
                    _Etiqueta('${formatarKg(resumo.volumeKg)} kg'),
                  if (resumo.pendente)
                    const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconePendente(),
                        SizedBox(width: 4),
                        Text(
                          'Aguardando envio',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppCores.laranjaTexto,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Etiqueta extends StatelessWidget {
  const _Etiqueta(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppCores.fundo,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        texto,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }
}
