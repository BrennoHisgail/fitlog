import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/database/app_database.dart';
import '../../../core/localizacao/localizacao_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../academia/cubit/academia_cubit.dart';
import '../../academia/data/academia_repository.dart';
import '../../treino/data/treino_repository.dart';
import '../cubit/sessao_cubit.dart';
import 'registro_sessao_page.dart';

/// Início de uma sessão a partir da ficha:
/// 1. se já existe uma em andamento, oferece continuar ou descartar;
/// 2. pergunta onde está treinando, sugerindo a academia mais próxima (GPS);
/// 3. cria a sessão e abre a tela de registro.
Future<void> iniciarSessao(BuildContext context, Ficha ficha) async {
  final ativa = context.read<SessaoAtivaCubit>().state;
  if (ativa != null) {
    final escolha = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Treino em andamento'),
        content: Text(
          'Você ainda não finalizou o "${ativa.treinoNome}". '
          'O que quer fazer?',
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppCores.erro),
            onPressed: () => Navigator.pop(context, 'descartar'),
            child: const Text('Descartar e iniciar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
            onPressed: () => Navigator.pop(context, 'continuar'),
            child: const Text('Continuar'),
          ),
        ],
      ),
    );
    if (!context.mounted || escolha == null) return;
    if (escolha == 'continuar') {
      abrirRegistro(context, ativa.sessao.id);
      return;
    }
    await context.read<SessaoCubit>().remover(ativa.sessao.id);
    if (!context.mounted) return;
  }

  final academia = await showModalBottomSheet<_EscolhaAcademia>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    backgroundColor: AppCores.fundo,
    builder: (_) => MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: context.read<LocalizacaoService>()),
        RepositoryProvider.value(value: context.read<AcademiaRepository>()),
      ],
      child: BlocProvider.value(
        value: context.read<AcademiaCubit>(),
        child: _SeletorAcademia(ficha: ficha),
      ),
    ),
  );
  if (academia == null || !context.mounted) return;

  final id = await context.read<SessaoCubit>().iniciar(
    ficha,
    academiaId: academia.id,
  );
  if (id != null && context.mounted) abrirRegistro(context, id);
}

void abrirRegistro(BuildContext context, String sessaoId) {
  Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => RegistroSessaoPage(sessaoId: sessaoId)),
  );
}

/// `id` nulo = treinar sem academia.
class _EscolhaAcademia {
  const _EscolhaAcademia(this.id);
  final String? id;
}

class _SeletorAcademia extends StatefulWidget {
  const _SeletorAcademia({required this.ficha});

  final Ficha ficha;

  @override
  State<_SeletorAcademia> createState() => _SeletorAcademiaState();
}

class _SeletorAcademiaState extends State<_SeletorAcademia> {
  String? _escolhida;
  String? _sugerida;
  bool _buscando = true;
  String? _avisoGps;

  @override
  void initState() {
    super.initState();
    _sugerir();
  }

  Future<void> _sugerir() async {
    try {
      final posicao = await context.read<LocalizacaoService>().posicaoAtual();
      if (!mounted) return;
      final perto = await context.read<AcademiaRepository>().maisProxima(
        posicao,
      );
      if (!mounted) return;
      setState(() {
        _sugerida = perto?.id;
        _escolhida ??= perto?.id;
        if (perto == null) _avisoGps = 'Nenhuma academia cadastrada por perto.';
      });
    } on LocalizacaoFalha catch (e) {
      if (mounted) setState(() => _avisoGps = e.mensagem);
    } finally {
      if (mounted) setState(() => _buscando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final academias = context.watch<AcademiaCubit>().itens;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Onde você está treinando?',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              if (_buscando) ...[
                const SizedBox.square(
                  dimension: 14,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  _buscando
                      ? 'Procurando academia próxima...'
                      : _avisoGps ?? 'Sugerimos a mais próxima de você.',
                  style: const TextStyle(color: AppCores.textoSecundario),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.45,
            ),
            child: RadioGroup<String?>(
              groupValue: _escolhida,
              onChanged: (v) => setState(() => _escolhida = v),
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final AcademiaData a in academias)
                    RadioListTile<String?>(
                      value: a.id,
                      title: Text(
                        a.nome,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: a.id == _sugerida
                          ? const Text(
                              'Mais próxima',
                              style: TextStyle(
                                color: AppCores.laranjaTexto,
                                fontWeight: FontWeight.w700,
                              ),
                            )
                          : null,
                    ),
                  const RadioListTile<String?>(
                    value: null,
                    title: Text('Sem academia'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () =>
                Navigator.pop(context, _EscolhaAcademia(_escolhida)),
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text('Iniciar ${widget.ficha.treino.nome}'),
          ),
        ],
      ),
    );
  }
}
