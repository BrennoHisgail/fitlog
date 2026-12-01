import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/sync/remote_gateway.dart';
import '../../../core/theme/app_theme.dart';

/// Foto da máquina: do aparelho (funciona offline) ou, se ela foi tirada em
/// outro aparelho, baixada do Supabase Storage por um link temporário.
class FotoExercicio extends StatelessWidget {
  const FotoExercicio({
    super.key,
    required this.fotoLocal,
    required this.fotoUrl,
    this.altura,
    this.largura,
    this.raio = 20,
    this.iconeVazio = 40,
  });

  final String? fotoLocal;
  final String? fotoUrl;
  final double? altura;
  final double? largura;
  final double raio;
  final double iconeVazio;

  @override
  Widget build(BuildContext context) {
    // No navegador não há arquivos locais: só a foto do servidor.
    final local = fotoLocal == null || kIsWeb ? null : File(fotoLocal!);
    final Widget conteudo;
    if (local != null && local.existsSync()) {
      conteudo = Image.file(local, fit: BoxFit.cover);
    } else if (fotoUrl != null) {
      conteudo = FutureBuilder<String>(
        future: context.read<RemoteGateway>().urlFoto(fotoUrl!),
        builder: (context, snap) => snap.hasData
            ? Image.network(
                snap.data!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _vazio(),
              )
            : snap.hasError
            ? _vazio()
            : const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    } else {
      conteudo = _vazio();
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(raio),
      child: Container(
        height: altura,
        width: largura,
        color: AppCores.borda,
        child: conteudo,
      ),
    );
  }

  Widget _vazio() => Center(
    child: Icon(
      Icons.photo_camera_outlined,
      size: iconeVazio,
      color: AppCores.textoSecundario,
    ),
  );
}
