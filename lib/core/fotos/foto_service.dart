import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

enum OrigemFoto { camera, galeria }

/// Câmera e galeria (recurso nativo). A foto é reduzida (1280 px, qualidade
/// 80) e copiada para a pasta do app, então continua disponível offline.
abstract class FotoService {
  /// Caminho da foto salva no aparelho, ou `null` se o usuário cancelou.
  Future<String?> obter(OrigemFoto origem, {required String nomeBase});
}

class ImagePickerFotoService implements FotoService {
  final _picker = ImagePicker();

  @override
  Future<String?> obter(OrigemFoto origem, {required String nomeBase}) async {
    if (kIsWeb) {
      throw Exception(
        'No navegador as fotos não estão disponíveis. Use o app.',
      );
    }
    final XFile? arquivo;
    try {
      arquivo = await _picker.pickImage(
        source: origem == OrigemFoto.camera
            ? ImageSource.camera
            : ImageSource.gallery,
        maxWidth: 1280,
        maxHeight: 1280,
        imageQuality: 80,
      );
    } catch (_) {
      throw Exception(
        origem == OrigemFoto.camera
            ? 'Não foi possível abrir a câmera. Verifique a permissão.'
            : 'Não foi possível abrir a galeria.',
      );
    }
    if (arquivo == null) return null;

    final docs = await getApplicationDocumentsDirectory();
    final pasta = Directory(p.join(docs.path, 'fotos'));
    await pasta.create(recursive: true);
    // Nome com horário: trocar a foto gera um arquivo novo (sem cache velho).
    final destino = p.join(
      pasta.path,
      '${nomeBase}_${DateTime.now().millisecondsSinceEpoch}.jpg',
    );
    await File(arquivo.path).copy(destino);
    return destino;
  }
}
