import 'dart:convert';
import 'dart:async';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:movie_test/data/models/movie.dart';

class MoviesRepository {
  final String baseUrl;
  final String? apiKey;
  final String? bearerToken;
  final String language;
  final int page;
  MoviesRepository({
    this.baseUrl = 'https://api.themoviedb.org/3/movie/popular',
    this.apiKey,
    this.bearerToken,
    this.language = 'en-US',
    this.page = 1,
  });

  Future<List<Movie>> loadMovies() async {
    final Uri uri = Uri.parse(baseUrl).replace(
      queryParameters: {
        if (apiKey != null && apiKey!.isNotEmpty) 'api_key': apiKey!,
        if (baseUrl.contains('themoviedb.org')) 'language': language,
        if (baseUrl.contains('themoviedb.org')) 'page': page.toString(),
      },
    );
    try {
      final Map<String, String> headers = <String, String>{
        if (bearerToken != null && bearerToken!.isNotEmpty)
          'Authorization': 'Bearer $bearerToken',
        'Accept': 'application/json',
      };
      final res = await http.get(uri, headers: headers).timeout(const Duration(seconds: 8));
      if (res.statusCode != 200) {
        throw Exception('Failed to load movies: ${res.statusCode}');
      }
      final dynamic decoded = json.decode(res.body);
      late final List<dynamic> list;
      if (decoded is Map<String, dynamic> && decoded['results'] is List) {
        list = decoded['results'] as List<dynamic>;
      } else if (decoded is List) {
        list = decoded;
      } else {
        throw Exception('Unexpected response format');
      }
      return list
          .whereType<Map<String, dynamic>>()
          .map((e) => Movie.fromMap(e))
          .toList();
    } on SocketException {
      throw Exception('No internet connection');
    } on TimeoutException {
      throw Exception('Request timed out');
    }
  }
}


