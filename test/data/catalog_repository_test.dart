import 'dart:convert';

import 'package:flutter_ecommerce_app/data/api_client.dart';
import 'package:flutter_ecommerce_app/data/catalog_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:http/http.dart' as http;

HttpCatalogRepository repositoryReturning(
  Object body, {
  void Function(Uri uri)? onRequest,
}) {
  return HttpCatalogRepository(
    client: ApiClient(
      client: MockClient((request) async {
        onRequest?.call(request.url);
        return http.Response(jsonEncode(body), 200);
      }),
    ),
  );
}

void main() {
  test('fetchCategories memanggil /products/categories', () async {
    late Uri uri;
    final repository = repositoryReturning(
      [
        {'slug': 'beauty', 'name': 'Beauty'},
      ],
      onRequest: (u) => uri = u,
    );

    final categories = await repository.fetchCategories();

    expect(uri.path, '/products/categories');
    expect(categories.single.slug, 'beauty');
  });

  test('fetchProducts tanpa argumen memanggil /products', () async {
    late Uri uri;
    final repository = repositoryReturning(
      {'products': <dynamic>[], 'total': 0},
      onRequest: (u) => uri = u,
    );

    await repository.fetchProducts();

    expect(uri.path, '/products');
    expect(uri.queryParameters['limit'], '20');
    expect(uri.queryParameters['skip'], '0');
  });

  test('fetchProducts dengan categorySlug memakai endpoint kategori', () async {
    late Uri uri;
    final repository = repositoryReturning(
      {'products': <dynamic>[], 'total': 0},
      onRequest: (u) => uri = u,
    );

    await repository.fetchProducts(categorySlug: 'beauty');

    expect(uri.path, '/products/category/beauty');
  });

  test('fetchProducts dengan query memakai endpoint pencarian', () async {
    late Uri uri;
    final repository = repositoryReturning(
      {'products': <dynamic>[], 'total': 0},
      onRequest: (u) => uri = u,
    );

    await repository.fetchProducts(query: 'Apple');

    expect(uri.path, '/products/search');
    expect(uri.queryParameters['q'], 'Apple');
  });

  test('fetchProductDetail memanggil /products/<id>', () async {
    late Uri uri;
    final repository = repositoryReturning(
      {'id': 5, 'title': 'x'},
      onRequest: (u) => uri = u,
    );

    final detail = await repository.fetchProductDetail(5);

    expect(uri.path, '/products/5');
    expect(detail.id, 5);
  });

  test('fetchBrands menarik semua produk dan menyaring yang tak bermerek',
      () async {
    late Uri uri;
    final repository = repositoryReturning(
      {
        'products': [
          {'brand': 'Apple', 'thumbnail': 'a.webp'},
          {'thumbnail': 'b.webp'},
        ],
      },
      onRequest: (u) => uri = u,
    );

    final brands = await repository.fetchBrands();

    expect(uri.path, '/products');
    expect(uri.queryParameters['limit'], '0');
    expect(uri.queryParameters['select'], 'brand,thumbnail');
    expect(brands.map((b) => b.name), ['Apple']);
  });

  test('fetchShops memetakan /users', () async {
    late Uri uri;
    final repository = repositoryReturning(
      {
        'users': [
          {
            'id': 1,
            'firstName': 'Emily',
            'lastName': 'Johnson',
            'phone': '123',
            'image': 'i.png',
            'company': {'name': 'Acme'},
          },
        ],
      },
      onRequest: (u) => uri = u,
    );

    final shops = await repository.fetchShops();

    expect(uri.path, '/users');
    expect(shops.single.shopName, 'Acme');
  });
}
