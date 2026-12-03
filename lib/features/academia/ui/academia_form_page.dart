import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/database/app_database.dart';
import '../../../core/localizacao/localizacao_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/ui/crud_view.dart';
import '../cubit/academia_cubit.dart';
import 'buscar_academias_sheet.dart';

/// Cadastro e edição de academia, com a localização atual do aparelho.
class AcademiaFormPage extends StatefulWidget {
  const AcademiaFormPage({super.key, this.academia});

  final AcademiaData? academia;

  @override
  State<AcademiaFormPage> createState() => _AcademiaFormPageState();
}

class _AcademiaFormPageState extends State<AcademiaFormPage> {
  late final _nome = TextEditingController(text: widget.academia?.nome);
  late final _endereco = TextEditingController(text: widget.academia?.endereco);
  late Coordenada? _posicao = widget.academia?.latitude == null
      ? null
      : (
          latitude: widget.academia!.latitude!,
          longitude: widget.academia!.longitude!,
        );
  bool _buscandoGps = false;
  bool _salvando = false;
  String? _erroGps;

  bool get _editando => widget.academia != null;

  @override
  void dispose() {
    _nome.dispose();
    _endereco.dispose();
    super.dispose();
  }

  Future<void> _usarLocalizacao() async {
    setState(() {
      _buscandoGps = true;
      _erroGps = null;
    });
    try {
      final p = await context.read<LocalizacaoService>().posicaoAtual();
      if (mounted) setState(() => _posicao = p);
    } on LocalizacaoFalha catch (e) {
      if (mounted) setState(() => _erroGps = e.mensagem);
    } finally {
      if (mounted) setState(() => _buscandoGps = false);
    }
  }

  Future<void> _buscarPorPerto() async {
    final escolhida = await buscarAcademiasPorPerto(context);
    if (escolhida == null || !mounted) return;
    setState(() {
      _nome.text = escolhida.nome;
      _endereco.text = escolhida.endereco ?? '';
      _posicao = escolhida.posicao;
      _erroGps = null;
    });
  }

  Future<void> _salvar() async {
    setState(() => _salvando = true);
    final ok = await context.read<AcademiaCubit>().salvar(
      id: widget.academia?.id,
      nome: _nome.text,
      endereco: _endereco.text,
      latitude: _posicao?.latitude,
      longitude: _posicao?.longitude,
    );
    if (!mounted) return;
    setState(() => _salvando = false);
    if (ok) Navigator.pop(context);
  }

  Future<void> _remover() async {
    final cubit = context.read<AcademiaCubit>();
    final sessoes = await cubit.contarSessoes(widget.academia!.id);
    if (!mounted) return;
    final ok = await confirmarRemocao(
      context,
      titulo: 'Remover academia?',
      mensagem: sessoes == 0
          ? 'Esta academia será removida.'
          : 'Esta academia tem $sessoes '
                '${sessoes == 1 ? 'sessão' : 'sessões'} no histórico. '
                'Elas serão mantidas.',
    );
    if (!ok || !mounted) return;
    if (await cubit.remover(widget.academia!.id) && mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_editando ? 'Editar academia' : 'Nova academia'),
        actions: [
          if (_editando)
            IconButton(
              tooltip: 'Remover',
              onPressed: _remover,
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FilledButton.tonalIcon(
            style: FilledButton.styleFrom(
              backgroundColor: AppCores.laranjaSuave,
              foregroundColor: AppCores.texto,
            ),
            onPressed: _buscarPorPerto,
            icon: const Icon(Icons.travel_explore),
            label: const Text('Buscar academias por perto'),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(4, 6, 4, 16),
            child: Text(
              'Escolha uma academia real do mapa (precisa de internet) '
              'ou preencha abaixo.',
              style: TextStyle(color: AppCores.textoSecundario, fontSize: 13),
            ),
          ),
          TextField(
            controller: _nome,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Nome *'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _endereco,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(labelText: 'Endereço'),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        _posicao == null
                            ? Icons.location_off_outlined
                            : Icons.place,
                        color: _posicao == null
                            ? AppCores.textoSecundario
                            : AppCores.laranja,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _posicao == null
                              ? 'Sem localização'
                              : 'Localização salva',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _posicao == null
                        ? 'Use o GPS estando na academia para o app sugerir '
                              'ela quando você iniciar um treino.'
                        : '${_posicao!.latitude.toStringAsFixed(5)}, '
                              '${_posicao!.longitude.toStringAsFixed(5)}',
                    style: const TextStyle(color: AppCores.textoSecundario),
                  ),
                  if (_erroGps != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _erroGps!,
                      style: const TextStyle(color: AppCores.erro),
                    ),
                  ],
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppCores.fundo,
                    ),
                    onPressed: _buscandoGps ? null : _usarLocalizacao,
                    icon: _buscandoGps
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.my_location),
                    label: Text(
                      _posicao == null
                          ? 'Usar minha localização'
                          : 'Atualizar localização',
                    ),
                  ),
                  if (_posicao != null)
                    TextButton(
                      onPressed: () => setState(() => _posicao = null),
                      child: const Text('Remover localização'),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _salvando ? null : _salvar,
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }
}
