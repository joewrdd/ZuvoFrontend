import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:giphy_get/giphy_get.dart';
import 'package:http/http.dart' as http;

class GiphyService {
  static final GiphyService _instance = GiphyService._internal();
  factory GiphyService() => _instance;
  GiphyService._internal();

  late final String _apiKey;

  void initialize() {
    _apiKey = dotenv.env['GIPHY_API'] ?? '';
  }

  String get apiKey => _apiKey;

  Future<List<GiphyGif>> getTrendingGifs({
    int limit = 20,
    int offset = 0,
  }) async {
    if (_apiKey.isEmpty) {
      throw Exception('Giphy API Key Not Found');
    }

    final url = Uri.parse(
      'https://api.giphy.com/v1/gifs/trending?api_key=$_apiKey&limit=$limit&offset=$offset&rating=g',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed To Load Trending GIFs: ${response.statusCode}');
    }

    final jsonData = json.decode(response.body);
    final List<dynamic> gifs = jsonData['data'];

    return gifs.map((gif) => GiphyGif.fromJson(gif)).toList();
  }

  Future<List<GiphyGif>> searchGifs(
    String query, {
    int limit = 20,
    int offset = 0,
  }) async {
    if (_apiKey.isEmpty) {
      throw Exception('Giphy API Key Not Found');
    }

    if (query.trim().isEmpty) {
      throw Exception('Search Query Cannot Be Empty');
    }

    final encodedQuery = Uri.encodeComponent(query.trim());
    final url = Uri.parse(
      'https://api.giphy.com/v1/gifs/search?api_key=$_apiKey&q=$encodedQuery&limit=$limit&offset=$offset&rating=g',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed To Search GIFs: ${response.statusCode}');
    }

    final jsonData = json.decode(response.body);
    final List<dynamic> gifs = jsonData['data'];

    return gifs.map((gif) => GiphyGif.fromJson(gif)).toList();
  }
}
