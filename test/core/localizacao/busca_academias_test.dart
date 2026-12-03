import 'package:fitlog/core/localizacao/busca_academias_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const centro = (latitude: -27.5954, longitude: -48.5480);

  test('lê academias do OpenStreetMap, ordena por distância e ignora '
      'sem nome ou repetidas', () {
    final lista = OpenStreetMapBuscaAcademias.lerResposta({
      'elements': [
        {
          'type': 'way',
          'center': {'lat': -27.6054, 'lon': -48.5480},
          'tags': {
            'name': 'Academia Longe',
            'addr:street': 'Rua das Flores',
            'addr:housenumber': '100',
            'addr:suburb': 'Centro',
          },
        },
        {
          'type': 'node',
          'lat': -27.5964,
          'lon': -48.5480,
          'tags': {'name': 'Academia Perto'},
        },
        // A mesma academia como prédio: deve ser ignorada.
        {
          'type': 'way',
          'center': {'lat': -27.5965, 'lon': -48.5481},
          'tags': {'name': 'Academia Perto'},
        },
        {
          'type': 'node',
          'lat': -27.5960,
          'lon': -48.5480,
          'tags': {'leisure': 'fitness_centre'},
        },
      ],
    }, centro);

    expect(lista.map((a) => a.nome), ['Academia Perto', 'Academia Longe']);
    expect(lista.first.distanciaMetros, closeTo(111, 5));
    expect(lista.first.endereco, isNull);
    expect(lista.last.endereco, 'Rua das Flores, 100 - Centro');
    expect(lista.last.posicao.latitude, -27.6054);
  });

  test('lê academias do Photon (GeoJSON)', () {
    final lista = OpenStreetMapBuscaAcademias.lerPhoton({
      'features': [
        {
          'properties': {
            'name': 'Fitness Point',
            'street': 'Rodovia Virgílio Várzea',
            'district': 'Saco Grande',
          },
          'geometry': {
            'coordinates': [-48.5480, -27.5974],
          },
        },
        {
          'properties': {'name': 'Academia GO!'},
          'geometry': {
            'coordinates': [-48.5480, -27.5964],
          },
        },
        {
          'properties': <String, dynamic>{},
          'geometry': {
            'coordinates': [-48.5480, -27.5960],
          },
        },
      ],
    }, centro);

    expect(lista.map((a) => a.nome), ['Academia GO!', 'Fitness Point']);
    expect(lista.last.endereco, 'Rodovia Virgílio Várzea - Saco Grande');
    expect(lista.last.posicao.longitude, -48.5480);
  });

  test('resposta vazia vira lista vazia', () {
    expect(OpenStreetMapBuscaAcademias.lerResposta({}, centro), isEmpty);
  });
}
