import 'dart:convert';

import 'package:http/http.dart' as http;

/// Kegagalan saat memanggil API katalog.
class ApiException implements Exception {
  ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => 'ApiException: $message';
}

/// Pembungkus HTTP tipis. Tidak mengetahui apa pun tentang model domain.
class ApiClient {
  ApiClient({http.Client? client, this.baseUrl = 'https://dummyjson.com'})
      : _client = client ?? http.Client();

  final http.Client _client;
  final String baseUrl;

  Future<Map<String, dynamic>> getJson(
    String path, {
    Map<String, String>? query,
  }) async {
    final decoded = await _get(path, query);
    if (decoded is! Map<String, dynamic>) {
      throw ApiException('Diharapkan objek JSON dari $path');
    }
    return decoded;
  }

  Future<List<dynamic>> getJsonList(
    String path, {
    Map<String, String>? query,
  }) async {
    final decoded = await _get(path, query);
    if (decoded is! List) {
      throw ApiException('Diharapkan array JSON dari $path');
    }
    return decoded;
  }

  Future<dynamic> _get(String path, Map<String, String>? query) async {
    final uri = Uri.parse('$baseUrl$path').replace(queryParameters: query);

    final http.Response response;
    try {
      response = await _client.get(uri);
    } catch (error) {
      throw ApiException('Gangguan jaringan saat memanggil $uri: $error');
    }

    if (response.statusCode != 200) {
      throw ApiException(
        'Permintaan ke $uri gagal',
        statusCode: response.statusCode,
      );
    }

    try {
      return json.decode(response.body);
    } on FormatException catch (error) {
      throw ApiException('JSON tidak valid dari $uri: ${error.message}');
    }
  }
}
