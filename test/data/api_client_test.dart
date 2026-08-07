import 'dart:convert';

import 'package:flutter_ecommerce_app/data/api_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:http/http.dart' as http;

void main() {
  test('getJson mengembalikan objek JSON dan menyusun query', () async {
    late Uri captured;
    final client = ApiClient(
      client: MockClient((request) async {
        captured = request.url;
        return http.Response(jsonEncode({'ok': true}), 200);
      }),
    );

    final result = await client.getJson('/products', query: {'limit': '5'});

    expect(result['ok'], isTrue);
    expect(captured.path, '/products');
    expect(captured.queryParameters['limit'], '5');
  });

  test('getJsonList mengembalikan array JSON', () async {
    final client = ApiClient(
      client: MockClient((_) async => http.Response('[{"slug":"beauty"}]', 200)),
    );

    final result = await client.getJsonList('/products/categories');

    expect(result, hasLength(1));
  });

  test('melempar ApiException saat status bukan 200', () async {
    final client = ApiClient(
      client: MockClient((_) async => http.Response('nope', 404)),
    );

    expect(
      () => client.getJson('/products/999999'),
      throwsA(isA<ApiException>().having((e) => e.statusCode, 'statusCode', 404)),
    );
  });

  test('melempar ApiException saat JSON tidak valid', () async {
    final client = ApiClient(
      client: MockClient((_) async => http.Response('bukan json', 200)),
    );

    expect(() => client.getJson('/products'), throwsA(isA<ApiException>()));
  });

  test('melempar ApiException saat bentuk JSON tidak sesuai harapan', () async {
    final client = ApiClient(
      client: MockClient((_) async => http.Response('[]', 200)),
    );

    expect(() => client.getJson('/products'), throwsA(isA<ApiException>()));
  });
}
