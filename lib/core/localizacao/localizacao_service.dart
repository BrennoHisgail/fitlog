import 'package:geolocator/geolocator.dart';

class LocalizacaoFalha implements Exception {
  const LocalizacaoFalha(this.mensagem);
  final String mensagem;

  @override
  String toString() => mensagem;
}

typedef Coordenada = ({double latitude, double longitude});

/// GPS do aparelho (recurso nativo). A permissão é pedida só na hora do uso.
abstract class LocalizacaoService {
  Future<Coordenada> posicaoAtual();

  /// Distância em metros entre dois pontos.
  static double distancia(Coordenada a, Coordenada b) =>
      Geolocator.distanceBetween(
        a.latitude,
        a.longitude,
        b.latitude,
        b.longitude,
      );
}

class GeolocatorLocalizacaoService implements LocalizacaoService {
  @override
  Future<Coordenada> posicaoAtual() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocalizacaoFalha('Ative a localização do aparelho.');
    }
    var permissao = await Geolocator.checkPermission();
    if (permissao == LocationPermission.denied) {
      permissao = await Geolocator.requestPermission();
    }
    if (permissao == LocationPermission.denied) {
      throw const LocalizacaoFalha('Permissão de localização negada.');
    }
    if (permissao == LocationPermission.deniedForever) {
      throw const LocalizacaoFalha(
        'Localização bloqueada. Libere nas configurações do aparelho.',
      );
    }
    try {
      final p = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );
      return (latitude: p.latitude, longitude: p.longitude);
    } catch (_) {
      throw const LocalizacaoFalha('Não foi possível obter a localização.');
    }
  }
}
