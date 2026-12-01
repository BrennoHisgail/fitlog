import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/ui/crud_view.dart';
import '../../../core/ui/formato.dart';
import '../../academia/cubit/academia_cubit.dart';
import '../cubit/registro_sessao_cubit.dart';
import '../cubit/sessao_cubit.dart';
import '../data/sessao_repository.dart';

/// Sessão finalizada: resumo, séries por exercício e edição posterior.
class SessaoDetalhePage extends StatelessWidget {
  const SessaoDetalhePage({super.key, required this.sessaoId});

  final String sessaoId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          RegistroSessaoCubit(context.read<SessaoRepository>(), sessaoId),
      child: BlocConsumer<RegistroSessaoCubit, RegistroState>(
        listenWhen: (_, atual) => atual is RegistroAtivo && atual.aviso != null,
        listener: (context, state) => ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text((state as RegistroAtivo).aviso!),
              backgroundColor: AppCores.erro,
            ),
          ),
        builder: (context, state) => switch (state) {
          RegistroCarregando() || RegistroEncerrado() => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
          RegistroErro(:final mensagem) => Scaffold(
            appBar: AppBar(),
            body: EstadoMensagem(
              icone: Icons.history,
              titulo: 'Sessão indisponível',
              mensagem: mensagem,
            ),
          ),
          RegistroAtivo(:final detalhe) => _Conteudo(detalhe: detalhe),
        },
      ),
    );
  }
}

class _Conteudo extends StatelessWidget {
  const _Conteudo({required this.detalhe});

  final SessaoDetalhe detalhe;

  Future<void> _remover(BuildContext context) async {
    final ok = await confirmarRemocao(
      context,
      titulo: 'Remover sessão?',
      mensagem: 'Ela sai do histórico, junto com as séries registradas.',
    );
    if (!ok || !context.mounted) return;
    if (await context.read<SessaoCubit>().remover(detalhe.sessao.id) &&
        context.mounted) {
      Navigator.pop(context);
    }
  }

  Future<void> _editarSerie(
    BuildContext context,
    SerieRealizadaData serie,
  ) async {
    final cubit = context.read<RegistroSessaoCubit>();
    final kg = TextEditingController(
      text: serie.cargaKg == null ? '' : formatarKg(serie.cargaKg!),
    );
    final reps = TextEditingController(text: '${serie.repeticoes ?? ''}');
    final salvar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Série ${serie.numeroSerie}'),
        content: Row(
          children: [
            Expanded(
              child: TextField(
                controller: kg,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                ],
                decoration: const InputDecoration(labelText: 'Carga (kg)'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: reps,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(labelText: 'Repetições'),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppCores.texto),
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
    if (salvar == true) {
      await cubit.concluirSerie(
        serie.id,
        lerKg(kg.text),
        int.tryParse(reps.text),
      );
    }
    kg.dispose();
    reps.dispose();
  }

  Future<void> _editarInfo(BuildContext context) async {
    final sessaoCubit = context.read<SessaoCubit>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppCores.fundo,
      builder: (_) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: sessaoCubit),
          BlocProvider.value(value: context.read<AcademiaCubit>()),
        ],
        child: _EdicaoSessao(detalhe: detalhe),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = detalhe.sessao;
    final inicio = s.dataHora.toLocal();
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            tooltip: 'Editar sessão',
            onPressed: () => _editarInfo(context),
            icon: const Icon(Icons.edit_outlined),
          ),
          IconButton(
            tooltip: 'Remover sessão',
            onPressed: () => _remover(context),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        children: [
          Text(
            detalhe.treino.nome,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Text(
            '${formatarDataLonga(inicio)}, ${formatarHora(inicio)}',
            style: const TextStyle(
              fontSize: 16,
              color: AppCores.textoSecundario,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(
                avatar: const Icon(Icons.place_outlined, size: 18),
                label: Text(detalhe.academia?.nome ?? 'Sem academia'),
              ),
              if (s.duracaoMinutos != null)
                Chip(
                  avatar: const Icon(Icons.timer_outlined, size: 18),
                  label: Text(formatarDuracao(s.duracaoMinutos!)),
                ),
              Chip(
                avatar: const Icon(Icons.check_circle_outline, size: 18),
                label: Text('${detalhe.seriesConcluidas} séries'),
              ),
            ],
          ),
          if (s.observacoes != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppCores.laranjaSuave,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                s.observacoes!,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
          const SizedBox(height: 8),
          for (final ex in detalhe.exercicios)
            Card(
              margin: const EdgeInsets.only(top: 10),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ex.exercicio.nome,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    for (final serie in ex.series)
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          radius: 14,
                          backgroundColor: AppCores.fundo,
                          foregroundColor: AppCores.texto,
                          child: Text(
                            '${serie.numeroSerie}',
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                        title: Text(
                          '${serie.cargaKg == null ? '–' : '${formatarKg(serie.cargaKg!)} kg'}'
                          ' × ${serie.repeticoes ?? '–'}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        trailing: const Icon(Icons.edit_outlined, size: 18),
                        onTap: () => _editarSerie(context, serie),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _EdicaoSessao extends StatefulWidget {
  const _EdicaoSessao({required this.detalhe});

  final SessaoDetalhe detalhe;

  @override
  State<_EdicaoSessao> createState() => _EdicaoSessaoState();
}

class _EdicaoSessaoState extends State<_EdicaoSessao> {
  late String? _academia = widget.detalhe.sessao.academiaId;
  late final _duracao = TextEditingController(
    text: '${widget.detalhe.sessao.duracaoMinutos ?? ''}',
  );
  late final _obs = TextEditingController(
    text: widget.detalhe.sessao.observacoes,
  );

  @override
  void dispose() {
    _duracao.dispose();
    _obs.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    final ok = await context.read<SessaoCubit>().atualizar(
      widget.detalhe.sessao.id,
      academiaId: _academia,
      duracaoMinutos: int.tryParse(_duracao.text),
      observacoes: _obs.text,
    );
    if (ok && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final academias = context.watch<AcademiaCubit>().itens;
    // A academia da sessão pode ter sido removida: continua escolhível.
    final atual = widget.detalhe.academia;
    final opcoes = [
      ...academias,
      if (atual != null && !academias.any((a) => a.id == atual.id)) atual,
    ];
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        20,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Editar sessão', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          DropdownButtonFormField<String?>(
            initialValue: _academia,
            decoration: const InputDecoration(labelText: 'Academia'),
            items: [
              const DropdownMenuItem(value: null, child: Text('Sem academia')),
              for (final a in opcoes)
                DropdownMenuItem(value: a.id, child: Text(a.nome)),
            ],
            onChanged: (v) => setState(() => _academia = v),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _duracao,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(labelText: 'Duração (minutos)'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _obs,
            minLines: 2,
            maxLines: 4,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(labelText: 'Observações'),
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _salvar, child: const Text('Salvar')),
        ],
      ),
    );
  }
}
