import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/localizacao/busca_academias_service.dart';
import '../../../core/localizacao/localizacao_service.dart';
import '../../../core/theme/app_theme.dart';

/// Abre a busca de academias reais perto do usuário (GPS + OpenStreetMap).
/// Devolve a academia escolhida, ou null se o usuário fechar.
Future<AcademiaEncontrada?> buscarAcademiasPorPerto(BuildContext context) {
  return showModalBottomSheet<AcademiaEncontrada>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: AppCores.fundo,
    builder: (_) => const _BuscarAcademiasSheet(),
  );
}

class _BuscarAcademiasSheet extends StatefulWidget {
  const _BuscarAcademiasSheet();

  @override
  State<_BuscarAcademiasSheet> createState() => _BuscarAcademiasSheetState();
}

class _BuscarAcademiasSheetState extends State<_BuscarAcademiasSheet> {
  String _etapa = 'Pegando sua localização...';
  List<AcademiaEncontrada>? _resultado;
  String? _erro;

  @override
  void initState() {
    super.initState();
    _buscar();
  }

  Future<void> _buscar() async {
    setState(() {
      _etapa = 'Pegando sua localização...';
      _resultado = null;
      _erro = null;
    });
    try {
      final aqui = await context.read<LocalizacaoService>().posicaoAtual();
      if (!mounted) return;
      setState(() => _etapa = 'Procurando academias no mapa...');
      final lista = await context.read<BuscaAcademiasService>().buscar(aqui);
      if (mounted) setState(() => _resultado = lista);
    } on LocalizacaoFalha catch (e) {
      if (mounted) setState(() => _erro = e.mensagem);
    } on BuscaAcademiasFalha catch (e) {
      if (mounted) setState(() => _erro = e.mensagem);
    } catch (_) {
      if (mounted) {
        setState(() => _erro = 'Não foi possível buscar agora. Tente de novo.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final altura = MediaQuery.sizeOf(context).height * 0.7;
    return SizedBox(
      height: altura,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
            child: Text(
              'Academias por perto',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Text(
              'Até 2 km de você, segundo o OpenStreetMap.',
              style: TextStyle(color: AppCores.textoSecundario),
            ),
          ),
          Expanded(child: _conteudo()),
        ],
      ),
    );
  }

  Widget _conteudo() {
    if (_erro != null) {
      return _Aviso(
        icone: Icons.wifi_off_rounded,
        texto: _erro!,
        acao: FilledButton(
          onPressed: _buscar,
          child: const Text('Tentar de novo'),
        ),
      );
    }
    final lista = _resultado;
    if (lista == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(_etapa),
          ],
        ),
      );
    }
    if (lista.isEmpty) {
      return const _Aviso(
        icone: Icons.search_off_rounded,
        texto:
            'Nenhuma academia encontrada por perto. '
            'Cadastre a sua manualmente.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      itemCount: lista.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        final a = lista[i];
        return Card(
          margin: EdgeInsets.zero,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            leading: const CircleAvatar(
              backgroundColor: AppCores.laranjaSuave,
              child: Icon(Icons.fitness_center, color: AppCores.laranjaTexto),
            ),
            title: Text(
              a.nome,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: a.endereco == null ? null : Text(a.endereco!),
            trailing: Text(
              _distancia(a.distanciaMetros),
              style: const TextStyle(
                color: AppCores.laranjaTexto,
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: () => Navigator.pop(context, a),
          ),
        );
      },
    );
  }

  static String _distancia(double metros) => metros < 1000
      ? '${metros.round()} m'
      : '${(metros / 1000).toStringAsFixed(1).replaceAll('.', ',')} km';
}

class _Aviso extends StatelessWidget {
  const _Aviso({required this.icone, required this.texto, this.acao});

  final IconData icone;
  final String texto;
  final Widget? acao;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icone, size: 40, color: AppCores.textoSecundario),
            const SizedBox(height: 12),
            Text(texto, textAlign: TextAlign.center),
            if (acao != null) ...[const SizedBox(height: 16), acao!],
          ],
        ),
      ),
    );
  }
}
