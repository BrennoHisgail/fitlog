import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/crud_cubit.dart';
import '../sync/sync_cubit.dart';
import '../theme/app_theme.dart';

/// Mostra explicitamente cada estado de um [CrudCubit]:
/// carregando, vazio (com ação), erro (com tentar de novo) e carregado.
/// Sucesso e erro de gravação aparecem como aviso no rodapé.
class CrudView<C extends CrudCubit<T>, T> extends StatelessWidget {
  const CrudView({
    super.key,
    required this.builder,
    required this.iconeVazio,
    required this.tituloVazio,
    required this.mensagemVazio,
    this.acaoVazio,
    this.onAcaoVazio,
  });

  final Widget Function(BuildContext context, List<T> itens) builder;
  final IconData iconeVazio;
  final String tituloVazio;
  final String mensagemVazio;
  final String? acaoVazio;
  final VoidCallback? onAcaoVazio;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<C, CrudState<T>>(
      listenWhen: (_, atual) =>
          atual is CrudSucesso<T> || (atual is CrudErro<T> && atual.deAcao),
      listener: (context, state) {
        final (texto, erro) = switch (state) {
          CrudSucesso<T>(:final mensagem) => (mensagem, false),
          CrudErro<T>(:final mensagem) => (mensagem, true),
          _ => ('', false),
        };
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(texto),
              backgroundColor: erro ? AppCores.erro : null,
            ),
          );
      },
      buildWhen: (_, atual) =>
          atual is! CrudSucesso<T> && !(atual is CrudErro<T> && atual.deAcao),
      builder: (context, state) => switch (state) {
        CrudInicial<T>() ||
        CrudCarregando<T>() ||
        CrudSucesso<T>() => const Center(child: CircularProgressIndicator()),
        CrudErro<T>(:final mensagem) => EstadoMensagem(
          icone: Icons.error_outline,
          titulo: 'Algo deu errado',
          mensagem: mensagem,
          acao: 'Tentar novamente',
          onAcao: () => context.read<C>().carregar(),
        ),
        CrudVazio<T>() => _comAtualizar(
          context,
          EstadoMensagem(
            icone: iconeVazio,
            titulo: tituloVazio,
            mensagem: mensagemVazio,
            acao: acaoVazio,
            onAcao: onAcaoVazio,
          ),
          rolavel: true,
        ),
        CrudCarregado<T>(:final itens) => _comAtualizar(
          context,
          builder(context, itens),
        ),
      },
    );
  }

  /// Puxar para baixo força a sincronização com o servidor.
  Widget _comAtualizar(
    BuildContext context,
    Widget filho, {
    bool rolavel = false,
  }) {
    return RefreshIndicator(
      onRefresh: () => context.read<SyncCubit>().sincronizar(),
      child: rolavel
          ? LayoutBuilder(
              builder: (context, c) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(height: c.maxHeight, child: filho),
              ),
            )
          : filho,
    );
  }
}

/// Mensagem centralizada com ícone e ação (lista vazia, erro...).
class EstadoMensagem extends StatelessWidget {
  const EstadoMensagem({
    super.key,
    required this.icone,
    required this.titulo,
    required this.mensagem,
    this.acao,
    this.onAcao,
  });

  final IconData icone;
  final String titulo;
  final String mensagem;
  final String? acao;
  final VoidCallback? onAcao;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppCores.laranjaSuave,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Icon(icone, size: 34),
            ),
            const SizedBox(height: 16),
            Text(titulo, style: tema.titleLarge, textAlign: TextAlign.center),
            const SizedBox(height: 6),
            Text(
              mensagem,
              textAlign: TextAlign.center,
              style: tema.bodyLarge?.copyWith(color: AppCores.textoSecundario),
            ),
            if (acao != null) ...[
              const SizedBox(height: 20),
              FilledButton(onPressed: onAcao, child: Text(acao!)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Confirmação padrão antes de remover algo.
Future<bool> confirmarRemocao(
  BuildContext context, {
  required String titulo,
  required String mensagem,
}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(titulo),
      content: Text(mensagem),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          style: TextButton.styleFrom(foregroundColor: AppCores.texto),
          child: const Text('Cancelar'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          style: TextButton.styleFrom(foregroundColor: AppCores.erro),
          child: const Text('Remover'),
        ),
      ],
    ),
  );
  return ok ?? false;
}

/// Ícone de "aguardando envio" para itens ainda não sincronizados.
class IconePendente extends StatelessWidget {
  const IconePendente({super.key});

  @override
  Widget build(BuildContext context) {
    return const Tooltip(
      message: 'Aguardando envio',
      child: Icon(
        Icons.cloud_upload_outlined,
        size: 18,
        color: AppCores.laranjaTexto,
      ),
    );
  }
}
