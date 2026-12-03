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

/// Usa o OpenStreetMap (API Overpass): gratuito e sem chave.
class OpenStreetMapBuscaAcademias implements BuscaAcademiasService {
  OpenStreetMapBuscaAcademias({http.Client? cliente})
    : _cliente = cliente ?? http.Client();

  final http.Client _cliente;

  static final _url = Uri.parse('https://overpass-api.de/api/interpreter');

  @override
  Future<List<AcademiaEncontrada>> buscar(
    Coordenada centro, {
    int raioMetros = 2000,
  }) async {
    final perto = '(around:$raioMetros,${centro.latitude},${centro.longitude})';
    final consulta =
        '[out:json][timeout:20];'
        '('
        'nwr["leisure"="fitness_centre"]$perto;'
        'nwr["leisure"="sports_centre"]["sport"~"fitness"]$perto;'
        'nwr["amenity"="gym"]$perto;'
        ');'
        'out center tags 60;';

    final http.Response resposta;
    try {
      resposta = await _cliente
          .post(
            _url,
            headers: {'User-Agent': 'FitLog/1.0 (app academico)'},
            body: {'data': consulta},
          )
          .timeout(const Duration(seconds: 25));
    } on SocketException {
      throw const BuscaAcademiasFalha(
        'Sem internet. A busca precisa de conexão; '
        'você ainda pode cadastrar a academia manualmente.',
      );
    } on TimeoutException {
      throw const BuscaAcademiasFalha(
        'O mapa demorou para responder. Tente de novo.',
      );
    } on http.ClientException {
      throw const BuscaAcademiasFalha(
        'Sem internet. A busca precisa de conexão; '
        'você ainda pode cadastrar a academia manualmente.',
      );
    }
    if (resposta.statusCode != 200) {
      throw const BuscaAcademiasFalha(
        'O serviço de mapas está ocupado. Tente de novo em instantes.',
      );
    }

    final json = jsonDecode(utf8.decode(resposta.bodyBytes));
    return lerResposta(json as Map<String, dynamic>, centro);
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

  static String? _endereco(Map<String, dynamic> tags) {
    final rua = tags['addr:street'] as String?;
    if (rua == null) return null;
    final numero = tags['addr:housenumber'] as String?;
    final bairro = tags['addr:suburb'] as String?;
    return [
      numero == null ? rua : '$rua, $numero',
      ?bairro,
    ].join(' - ');
  }
}
