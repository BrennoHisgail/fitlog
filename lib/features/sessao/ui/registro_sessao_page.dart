import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/ui/crud_view.dart';
import '../../../core/ui/formato.dart';
import '../../exercicio/ui/foto_exercicio.dart';
import '../cubit/registro_sessao_cubit.dart';
import '../data/sessao_repository.dart';

/// Registro da sessão em andamento: um exercício por vez, com a foto da
/// máquina, os ajustes e as séries (com o que foi feito na última vez).
class RegistroSessaoPage extends StatelessWidget {
  const RegistroSessaoPage({super.key, required this.sessaoId});

  final String sessaoId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          RegistroSessaoCubit(context.read<SessaoRepository>(), sessaoId),
      child: const _RegistroView(),
    );
  }
}

class _RegistroView extends StatefulWidget {
  const _RegistroView();

  @override
  State<_RegistroView> createState() => _RegistroViewState();
}

class _RegistroViewState extends State<_RegistroView> {
  final _paginas = PageController();
  int _pagina = 0;

  @override
  void dispose() {
    _paginas.dispose();
    super.dispose();
  }

  void _irPara(int pagina) => _paginas.animateToPage(
    pagina,
    duration: const Duration(milliseconds: 250),
    curve: Curves.easeOut,
  );

  Future<void> _finalizar(SessaoDetalhe d) async {
    final cubit = context.read<RegistroSessaoCubit>();
    final concluidas = d.seriesConcluidas;
    if (concluidas == 0) {
      final descartar = await confirmarRemocao(
        context,
        titulo: 'Nenhuma série registrada',
        mensagem: 'Deseja descartar este treino?',
      );
      if (descartar) await cubit.descartar();
      return;
    }
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Finalizar treino?'),
        content: Text(
          '$concluidas ${concluidas == 1 ? 'série registrada' : 'séries registradas'}. '
          'Séries não marcadas serão descartadas.',
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppCores.texto),
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Continuar treinando'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Finalizar'),
          ),
        ],
      ),
    );
    if (ok == true) await cubit.finalizar();
  }

  Future<void> _descartar() async {
    final cubit = context.read<RegistroSessaoCubit>();
    final ok = await confirmarRemocao(
      context,
      titulo: 'Descartar treino?',
      mensagem: 'As séries registradas nesta sessão serão apagadas.',
    );
    if (ok) await cubit.descartar();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegistroSessaoCubit, RegistroState>(
      listener: (context, state) {
        if (state is RegistroEncerrado) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  state.descartada ? 'Treino descartado.' : 'Treino salvo!',
                ),
              ),
            );
          Navigator.of(context).popUntil((r) => r.isFirst);
        } else if (state is RegistroAtivo && state.aviso != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.aviso!),
                backgroundColor: AppCores.erro,
              ),
            );
        }
      },
      builder: (context, state) => switch (state) {
        RegistroCarregando() || RegistroEncerrado() => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
        RegistroErro(:final mensagem) => Scaffold(
          appBar: AppBar(),
          body: EstadoMensagem(
            icone: Icons.error_outline,
            titulo: 'Algo deu errado',
            mensagem: mensagem,
          ),
        ),
        RegistroAtivo(:final detalhe) => _ativo(context, detalhe),
      },
    );
  }

  Widget _ativo(BuildContext context, SessaoDetalhe d) {
    final total = d.exercicios.length;
    final ultima = _pagina >= total - 1;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(d.treino.nome, style: const TextStyle(fontSize: 20)),
            Text(
              d.academia?.nome ?? 'Sem academia',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppCores.textoSecundario,
              ),
            ),
          ],
        ),
        actions: [
          _Cronometro(inicio: d.sessao.dataHora),
          PopupMenuButton<String>(
            onSelected: (v) => v == 'finalizar' ? _finalizar(d) : _descartar(),
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: 'finalizar',
                child: Text('Finalizar treino'),
              ),
              PopupMenuItem(
                value: 'descartar',
                child: Text('Descartar treino'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Exercício ${_pagina + 1} de $total',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppCores.textoSecundario,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    for (var i = 0; i < total; i++)
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _irPara(i),
                          child: Container(
                            height: 6,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                              color: i <= _pagina
                                  ? AppCores.laranja
                                  : AppCores.borda,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: PageView.builder(
              controller: _paginas,
              itemCount: total,
              onPageChanged: (p) => setState(() => _pagina = p),
              itemBuilder: (context, i) => _PaginaExercicio(
                key: ValueKey(d.exercicios[i].exercicio.id),
                item: d.exercicios[i],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            children: [
              if (_pagina > 0) ...[
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 56),
                  ),
                  onPressed: () => _irPara(_pagina - 1),
                  child: const Text('Anterior'),
                ),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: FilledButton(
                  onPressed: ultima
                      ? () => _finalizar(d)
                      : () => _irPara(_pagina + 1),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          ultima ? 'Finalizar treino' : 'Próximo exercício',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(ultima ? Icons.check : Icons.chevron_right),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Cronometro extends StatefulWidget {
  const _Cronometro({required this.inicio});

  final DateTime inicio;

  @override
  State<_Cronometro> createState() => _CronometroState();
}

class _CronometroState extends State<_Cronometro> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final decorrido = DateTime.now().toUtc().difference(widget.inicio.toUtc());
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppCores.texto,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        formatarCronometro(decorrido.isNegative ? Duration.zero : decorrido),
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontFeatures: [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}

class _PaginaExercicio extends StatelessWidget {
  const _PaginaExercicio({super.key, required this.item});

  final ExercicioNaSessao item;

  @override
  Widget build(BuildContext context) {
    final e = item.exercicio;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      children: [
        FotoExercicio(fotoLocal: e.fotoLocal, fotoUrl: e.fotoUrl, altura: 190),
        const SizedBox(height: 12),
        Text(e.nome, style: Theme.of(context).textTheme.headlineSmall),
        Text(
          '${e.grupoMuscular} · ${e.equipamento}',
          style: const TextStyle(color: AppCores.textoSecundario),
        ),
        if (e.ajustes != null) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppCores.laranjaSuave,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.tune, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    e.ajustes!,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 4),
            child: Column(
              children: [
                const _LinhaTabela(
                  serie: Text('SÉRIE'),
                  ultima: Text('ÚLTIMA VEZ'),
                  kg: Text('KG'),
                  reps: Text('REPS'),
                  acao: SizedBox(),
                  estilo: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                    color: AppCores.textoSecundario,
                  ),
                ),
                for (final s in item.series)
                  _LinhaSerie(
                    key: ValueKey(s.id),
                    serie: s,
                    ultima: item.ultimaVez[s.numeroSerie],
                    repsPlanejadas: item.repeticoesPlanejadas,
                  ),
                TextButton.icon(
                  onPressed: () =>
                      context.read<RegistroSessaoCubit>().adicionarSerie(e.id),
                  icon: const Icon(Icons.add),
                  label: const Text('Adicionar série'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LinhaTabela extends StatelessWidget {
  const _LinhaTabela({
    required this.serie,
    required this.ultima,
    required this.kg,
    required this.reps,
    required this.acao,
    this.estilo,
  });

  final Widget serie;
  final Widget ultima;
  final Widget kg;
  final Widget reps;
  final Widget acao;
  final TextStyle? estilo;

  @override
  Widget build(BuildContext context) {
    final linha = Row(
      children: [
        SizedBox(width: 44, child: Center(child: serie)),
        Expanded(child: ultima),
        SizedBox(width: 76, child: kg),
        const SizedBox(width: 8),
        SizedBox(width: 62, child: reps),
        const SizedBox(width: 8),
        SizedBox(width: 44, child: Center(child: acao)),
      ],
    );
    return estilo == null
        ? linha
        : DefaultTextStyle.merge(style: estilo, child: linha);
  }
}

class _LinhaSerie extends StatefulWidget {
  const _LinhaSerie({
    super.key,
    required this.serie,
    required this.ultima,
    required this.repsPlanejadas,
  });

  final SerieRealizadaData serie;
  final ({double? cargaKg, int? repeticoes})? ultima;
  final int? repsPlanejadas;

  @override
  State<_LinhaSerie> createState() => _LinhaSerieState();
}

class _LinhaSerieState extends State<_LinhaSerie> {
  late final _kg = TextEditingController(
    text: widget.serie.cargaKg == null ? '' : formatarKg(widget.serie.cargaKg!),
  );
  late final _reps = TextEditingController(
    text: widget.serie.repeticoes?.toString() ?? '',
  );

  bool get _feita => widget.serie.repeticoes != null;

  @override
  void dispose() {
    _kg.dispose();
    _reps.dispose();
    super.dispose();
  }

  /// Toque no "última vez": copia os valores para a série atual.
  void _copiarUltima() {
    final u = widget.ultima;
    if (u == null || _feita) return;
    setState(() {
      if (u.cargaKg != null) _kg.text = formatarKg(u.cargaKg!);
      if (u.repeticoes != null) _reps.text = '${u.repeticoes}';
    });
  }

  Future<void> _alternar() async {
    final cubit = context.read<RegistroSessaoCubit>();
    FocusScope.of(context).unfocus();
    if (_feita) {
      await cubit.desmarcarSerie(widget.serie.id, lerKg(_kg.text));
    } else {
      final reps = int.tryParse(_reps.text.trim()) ?? widget.repsPlanejadas;
      if (_reps.text.trim().isEmpty && reps != null) _reps.text = '$reps';
      final ok = await cubit.concluirSerie(
        widget.serie.id,
        lerKg(_kg.text),
        reps,
      );
      if (ok) HapticFeedback.lightImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    final u = widget.ultima;
    final textoUltima = u == null || u.repeticoes == null
        ? '–'
        : '${u.cargaKg == null ? '–' : formatarKg(u.cargaKg!)} × ${u.repeticoes}';
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: _feita ? AppCores.laranjaSuave : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: _LinhaTabela(
        serie: Text(
          '${widget.serie.numeroSerie}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        ultima: InkWell(
          onTap: u == null ? null : _copiarUltima,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              textoUltima,
              style: TextStyle(
                color: AppCores.textoSecundario,
                decoration: u == null || _feita
                    ? null
                    : TextDecoration.underline,
                decorationStyle: TextDecorationStyle.dotted,
              ),
            ),
          ),
        ),
        kg: _Campo(
          controller: _kg,
          rotulo: 'Carga da série ${widget.serie.numeroSerie} em kg',
          habilitado: !_feita,
          decimal: true,
        ),
        reps: _Campo(
          controller: _reps,
          rotulo: 'Repetições da série ${widget.serie.numeroSerie}',
          dica: widget.repsPlanejadas?.toString(),
          habilitado: !_feita,
        ),
        acao: IconButton(
          tooltip: _feita ? 'Corrigir série' : 'Concluir série',
          style: IconButton.styleFrom(
            backgroundColor: _feita ? AppCores.texto : AppCores.fundo,
            foregroundColor: _feita ? Colors.white : AppCores.textoSecundario,
            minimumSize: const Size(44, 44),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: _alternar,
          icon: const Icon(Icons.check, size: 22),
        ),
      ),
    );
  }
}

class _Campo extends StatelessWidget {
  const _Campo({
    required this.controller,
    required this.rotulo,
    required this.habilitado,
    this.dica,
    this.decimal = false,
  });

  final TextEditingController controller;
  final String rotulo;
  final bool habilitado;
  final String? dica;
  final bool decimal;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: rotulo,
      child: TextField(
        controller: controller,
        enabled: habilitado,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.numberWithOptions(decimal: decimal),
        inputFormatters: [
          FilteringTextInputFormatter.allow(
            RegExp(decimal ? r'[0-9.,]' : r'[0-9]'),
          ),
          LengthLimitingTextInputFormatter(decimal ? 6 : 3),
        ],
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        decoration: InputDecoration(
          hintText: dica,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          disabledBorder: InputBorder.none,
          filled: habilitado,
        ),
      ),
    );
  }
}
