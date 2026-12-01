import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/ui/formato.dart';
import '../../exercicio/cubit/exercicio_cubit.dart';
import '../cubit/treino_cubit.dart';
import '../data/treino_repository.dart';

/// Montagem da ficha: dados, dia da semana e exercícios (ordem, séries e
/// repetições planejadas).
class FichaFormPage extends StatefulWidget {
  const FichaFormPage({super.key, this.ficha});

  final Ficha? ficha;

  @override
  State<FichaFormPage> createState() => _FichaFormPageState();
}

class _FichaFormPageState extends State<FichaFormPage> {
  late final _nome = TextEditingController(text: widget.ficha?.treino.nome);
  late final _objetivo = TextEditingController(
    text: widget.ficha?.treino.objetivo,
  );
  late int? _dia = widget.ficha?.treino.diaSemana;
  late bool _ativo = widget.ficha?.treino.ativo ?? true;
  late final List<ItemEdicao> _itens = [
    for (final i in widget.ficha?.itens ?? const <ItemFicha>[])
      ItemEdicao(
        id: i.item.id,
        exercicio: i.exercicio,
        series: i.item.series,
        repeticoes: i.item.repeticoes,
      ),
  ];
  bool _salvando = false;

  @override
  void dispose() {
    _nome.dispose();
    _objetivo.dispose();
    super.dispose();
  }

  Future<void> _adicionar() async {
    final escolhidos = await showModalBottomSheet<List<ExercicioData>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppCores.fundo,
      builder: (_) => BlocProvider.value(
        value: context.read<ExercicioCubit>(),
        child: _SeletorExercicios(
          jaNaFicha: _itens.map((i) => i.exercicio.id).toSet(),
        ),
      ),
    );
    if (escolhidos == null || escolhidos.isEmpty) return;
    setState(() {
      _itens.addAll(
        escolhidos.map(
          (e) => ItemEdicao(exercicio: e, series: 3, repeticoes: 10),
        ),
      );
    });
  }

  Future<void> _salvar() async {
    setState(() => _salvando = true);
    final ok = await context.read<TreinoCubit>().salvar(
      id: widget.ficha?.treino.id,
      nome: _nome.text,
      objetivo: _objetivo.text,
      diaSemana: _dia,
      ativo: _ativo,
      itens: _itens,
    );
    if (!mounted) return;
    setState(() => _salvando = false);
    if (ok) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.ficha == null ? 'Nova ficha' : 'Editar ficha'),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton(
            onPressed: _salvando ? null : _salvar,
            child: const Text('Salvar ficha'),
          ),
        ),
      ),
      body: ReorderableListView(
        // A alça fica à esquerda (pontinhos); sem a automática do desktop.
        buildDefaultDragHandles: false,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        onReorderItem: (de, para) =>
            setState(() => _itens.insert(para, _itens.removeAt(de))),
        header: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nome,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Nome *',
                hintText: 'Ex.: Treino A',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _objetivo,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Objetivo',
                hintText: 'Ex.: Peito e Tríceps',
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Dia da semana',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final dia in [null, 1, 2, 3, 4, 5, 6, 7])
                  ChoiceChip(
                    label: Text(dia == null ? 'Nenhum' : siglaDia(dia)),
                    selected: _dia == dia,
                    showCheckmark: false,
                    selectedColor: AppCores.texto,
                    labelStyle: TextStyle(
                      color: _dia == dia ? Colors.white : AppCores.texto,
                      fontWeight: FontWeight.w700,
                    ),
                    onSelected: (_) => setState(() => _dia = dia),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                'Ficha ativa',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: const Text('Fichas inativas não aparecem no início.'),
              value: _ativo,
              onChanged: (v) => setState(() => _ativo = v),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Exercícios (${_itens.length})',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                TextButton.icon(
                  onPressed: _adicionar,
                  icon: const Icon(Icons.add),
                  label: const Text('Adicionar'),
                ),
              ],
            ),
            if (_itens.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'Nenhum exercício. Toque em Adicionar.',
                  style: TextStyle(color: AppCores.textoSecundario),
                ),
              ),
          ],
        ),
        children: [
          for (final (i, item) in _itens.indexed)
            _LinhaItem(
              key: ObjectKey(item),
              indice: i,
              item: item,
              onMudou: () => setState(() {}),
              onRemover: () => setState(() => _itens.removeAt(i)),
            ),
        ],
      ),
    );
  }
}

class _LinhaItem extends StatelessWidget {
  const _LinhaItem({
    super.key,
    required this.indice,
    required this.item,
    required this.onMudou,
    required this.onRemover,
  });

  final int indice;
  final ItemEdicao item;
  final VoidCallback onMudou;
  final VoidCallback onRemover;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 8, 8, 8),
        child: Row(
          children: [
            ReorderableDragStartListener(
              index: indice,
              child: const Padding(
                padding: EdgeInsets.all(8),
                child: Icon(Icons.drag_indicator),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.exercicio.nome,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  // Wrap: em telas estreitas os contadores vão para 2 linhas.
                  Wrap(
                    spacing: 12,
                    runSpacing: 4,
                    children: [
                      _Contador(
                        rotulo: 'séries',
                        valor: item.series,
                        min: 1,
                        max: 20,
                        onMudou: (v) {
                          item.series = v;
                          onMudou();
                        },
                      ),
                      _Contador(
                        rotulo: 'reps',
                        valor: item.repeticoes,
                        min: 1,
                        max: 100,
                        onMudou: (v) {
                          item.repeticoes = v;
                          onMudou();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Tirar da ficha',
              onPressed: onRemover,
              icon: const Icon(Icons.close),
            ),
          ],
        ),
      ),
    );
  }
}

class _Contador extends StatelessWidget {
  const _Contador({
    required this.rotulo,
    required this.valor,
    required this.min,
    required this.max,
    required this.onMudou,
  });

  final String rotulo;
  final int valor;
  final int min;
  final int max;
  final ValueChanged<int> onMudou;

  @override
  Widget build(BuildContext context) {
    final estilo = IconButton.styleFrom(
      backgroundColor: AppCores.fundo,
      minimumSize: const Size(36, 36),
      padding: EdgeInsets.zero,
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          style: estilo,
          tooltip: 'Menos $rotulo',
          onPressed: valor > min ? () => onMudou(valor - 1) : null,
          icon: const Icon(Icons.remove, size: 18),
        ),
        SizedBox(
          width: 44,
          child: Column(
            children: [
              Text(
                '$valor',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                rotulo,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppCores.textoSecundario,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          style: estilo,
          tooltip: 'Mais $rotulo',
          onPressed: valor < max ? () => onMudou(valor + 1) : null,
          icon: const Icon(Icons.add, size: 18),
        ),
      ],
    );
  }
}

/// Folha para escolher vários exercícios do catálogo de uma vez.
class _SeletorExercicios extends StatefulWidget {
  const _SeletorExercicios({required this.jaNaFicha});

  final Set<String> jaNaFicha;

  @override
  State<_SeletorExercicios> createState() => _SeletorExerciciosState();
}

class _SeletorExerciciosState extends State<_SeletorExercicios> {
  final _escolhidos = <ExercicioData>[];
  String _busca = '';

  @override
  Widget build(BuildContext context) {
    final termo = _busca.toLowerCase();
    final todos = context
        .watch<ExercicioCubit>()
        .itens
        .where((e) => e.nome.toLowerCase().contains(termo))
        .toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Adicionar exercícios',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 44),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                onPressed: () => Navigator.pop(context, _escolhidos),
                child: Text('Adicionar (${_escolhidos.length})'),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            onChanged: (v) => setState(() => _busca = v),
            decoration: const InputDecoration(
              hintText: 'Buscar',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        Expanded(
          child: todos.isEmpty
              ? const Center(
                  child: Text(
                    'Nenhum exercício encontrado.\n'
                    'Cadastre na aba Exercícios.',
                    textAlign: TextAlign.center,
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: todos.length,
                  itemBuilder: (context, i) {
                    final e = todos[i];
                    final naFicha = widget.jaNaFicha.contains(e.id);
                    return CheckboxListTile(
                      value: naFicha || _escolhidos.contains(e),
                      onChanged: naFicha
                          ? null
                          : (marcado) => setState(
                              () => marcado!
                                  ? _escolhidos.add(e)
                                  : _escolhidos.remove(e),
                            ),
                      title: Text(e.nome),
                      subtitle: Text(
                        naFicha
                            ? 'Já está na ficha'
                            : '${e.grupoMuscular} · ${e.equipamento}',
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
