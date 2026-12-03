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

  test('resposta vazia vira lista vazia', () {
    expect(OpenStreetMapBuscaAcademias.lerResposta({}, centro), isEmpty);
  });
}
