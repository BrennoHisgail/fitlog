import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'localizacao_service.dart';

/// Academia real encontrada no mapa, ainda não cadastrada no app.
class AcademiaEncontrada {
  const AcademiaEncontrada({
    required this.nome,
    required this.endereco,
    required this.posicao,
    required this.distanciaMetros,
  });

  final String nome;
  final String? endereco;
  final Coordenada posicao;
  final double distanciaMetros;
}

class BuscaAcademiasFalha implements Exception {
  const BuscaAcademiasFalha(this.mensagem);
  final String mensagem;

  @override
  String toString() => mensagem;
}

/// Busca academias reais perto de um ponto. Precisa de internet: é só uma
/// ajuda para cadastrar; o que for salvo continua funcionando offline.
abstract class BuscaAcademiasService {
  Future<List<AcademiaEncontrada>> buscar(
    Coordenada centro, {
    int raioMetros = 2000,
  });
}

/// Usa dados do OpenStreetMap: gratuitos e sem chave. Consulta o Photon
/// (Komoot) e, se ele falhar, a API Overpass.
class OpenStreetMapBuscaAcademias implements BuscaAcademiasService {
  OpenStreetMapBuscaAcademias({http.Client? cliente})
    : _cliente = cliente ?? http.Client();

  final http.Client _cliente;

  static const _cabecalhos = {'User-Agent': 'FitLog/1.0 (app academico)'};
  static const _semInternet = BuscaAcademiasFalha(
    'Sem internet. A busca precisa de conexão; '
    'você ainda pode cadastrar a academia manualmente.',
  );

  @override
  Future<List<AcademiaEncontrada>> buscar(
    Coordenada centro, {
    int raioMetros = 2000,
  }) async {
    for (final fonte in [_photon, _overpass]) {
      try {
        return await fonte(centro, raioMetros);
      } on SocketException {
        throw _semInternet;
      } on http.ClientException {
        throw _semInternet;
      } catch (_) {
        // Serviço fora do ar ou lento: tenta o próximo.
      }
    }
    throw const BuscaAcademiasFalha(
      'O serviço de mapas está indisponível. Tente de novo em instantes.',
    );
  }

  Future<List<AcademiaEncontrada>> _photon(
    Coordenada centro,
    int raioMetros,
  ) async {
    final url = Uri.https('photon.komoot.io', '/reverse', {
      'lat': '${centro.latitude}',
      'lon': '${centro.longitude}',
      'radius': '${raioMetros / 1000}',
      'limit': '40',
      'osm_tag': [
        'leisure:fitness_centre',
        'amenity:gym',
        'leisure:sports_centre',
      ],
    });
    final resposta = await _cliente
        .get(url, headers: _cabecalhos)
        .timeout(const Duration(seconds: 12));
    if (resposta.statusCode != 200) {
      throw HttpException('Photon ${resposta.statusCode}');
    }
    final json = jsonDecode(utf8.decode(resposta.bodyBytes));
    return lerPhoton(json as Map<String, dynamic>, centro);
  }

  Future<List<AcademiaEncontrada>> _overpass(
    Coordenada centro,
    int raioMetros,
  ) async {
    final perto = '(around:$raioMetros,${centro.latitude},${centro.longitude})';
    final consulta =
        '[out:json][timeout:20];'
        '('
        'nwr["leisure"="fitness_centre"]$perto;'
        'nwr["leisure"="sports_centre"]["sport"~"fitness"]$perto;'
        'nwr["amenity"="gym"]$perto;'
        ');'
        'out center tags 60;';

    final resposta = await _cliente
        .post(
          Uri.parse('https://overpass-api.de/api/interpreter'),
          headers: _cabecalhos,
          body: {'data': consulta},
        )
        .timeout(const Duration(seconds: 20));
    if (resposta.statusCode != 200) {
      throw HttpException('Overpass ${resposta.statusCode}');
    }
    final json = jsonDecode(utf8.decode(resposta.bodyBytes));
    return lerResposta(json as Map<String, dynamic>, centro);
  }

  /// Converte a resposta do Photon (GeoJSON). Separado para poder ser testado.
  static List<AcademiaEncontrada> lerPhoton(
    Map<String, dynamic> json,
    Coordenada centro,
  ) {
    final resultado = <AcademiaEncontrada>[];
    final vistos = <String>{};
    for (final f in (json['features'] as List? ?? const [])) {
      final props =
          ((f as Map)['properties'] as Map?)?.cast<String, dynamic>() ??
          const {};
      final nome = (props['name'] as String?)?.trim();
      final coords = (f['geometry'] as Map?)?['coordinates'] as List?;
      if (nome == null || nome.isEmpty || coords == null) continue;
      final posicao = (
        latitude: (coords[1] as num).toDouble(),
        longitude: (coords[0] as num).toDouble(),
      );
      if (!vistos.add(
        '${nome.toLowerCase()}|${posicao.latitude.toStringAsFixed(3)}',
      )) {
        continue;
      }
      resultado.add(
        AcademiaEncontrada(
          nome: nome,
          endereco: _montarEndereco(
            rua: props['street'] as String?,
            numero: props['housenumber'] as String?,
            bairro: (props['district'] ?? props['locality']) as String?,
          ),
          posicao: posicao,
          distanciaMetros: LocalizacaoService.distancia(centro, posicao),
        ),
      );
    }
    resultado.sort((a, b) => a.distanciaMetros.compareTo(b.distanciaMetros));
    return resultado.take(30).toList();
  }

  /// Converte a resposta do Overpass. Separado para poder ser testado.
  static List<AcademiaEncontrada> lerResposta(
    Map<String, dynamic> json,
    Coordenada centro,
  ) {
    final resultado = <AcademiaEncontrada>[];
    final vistos = <String>{};
    for (final e in (json['elements'] as List? ?? const [])) {
      final el = e as Map<String, dynamic>;
      final tags = (el['tags'] as Map?)?.cast<String, dynamic>() ?? const {};
      final nome = (tags['name'] as String?)?.trim();
      if (nome == null || nome.isEmpty) continue;

      // Nós têm lat/lon; áreas (prédios) trazem o centro.
      final ponto = (el['center'] as Map?) ?? el;
      final lat = (ponto['lat'] as num?)?.toDouble();
      final lon = (ponto['lon'] as num?)?.toDouble();
      if (lat == null || lon == null) continue;

      // A mesma academia pode vir como ponto e como prédio.
      if (!vistos.add('${nome.toLowerCase()}|${lat.toStringAsFixed(3)}')) {
        continue;
      }

      final posicao = (latitude: lat, longitude: lon);
      resultado.add(
        AcademiaEncontrada(
          nome: nome,
          endereco: _endereco(tags),
          posicao: posicao,
          distanciaMetros: LocalizacaoService.distancia(centro, posicao),
        ),
      );
    }
    resultado.sort((a, b) => a.distanciaMetros.compareTo(b.distanciaMetros));
    return resultado.take(30).toList();
  }

  static String? _endereco(Map<String, dynamic> tags) => _montarEndereco(
    rua: tags['addr:street'] as String?,
    numero: tags['addr:housenumber'] as String?,
    bairro: tags['addr:suburb'] as String?,
  );

  static String? _montarEndereco({
    String? rua,
    String? numero,
    String? bairro,
  }) {
    if (rua == null) return null;
    return [numero == null ? rua : '$rua, $numero', ?bairro].join(' - ');
  }
}
