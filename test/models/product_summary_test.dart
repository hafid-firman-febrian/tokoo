import 'package:flutter_ecommerce_app/models/product_summary.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('mengurai satu produk', () {
    final product = ProductSummary.fromJson({
      'id': 1,
      'title': 'Essence Mascara Lash Princess',
      'price': 9.99,
      'discountPercentage': 10.48,
      'thumbnail': 'https://cdn.dummyjson.com/thumbnail.webp',
    });

    expect(product.id, 1);
    expect(product.title, 'Essence Mascara Lash Princess');
    expect(product.price, 9.99);
    expect(product.thumbnail, 'https://cdn.dummyjson.com/thumbnail.webp');
  });

  test('menghitung harga setelah diskon', () {
    const product = ProductSummary(
      id: 1,
      title: 'x',
      thumbnail: '',
      price: 100,
      discountPercentage: 25,
    );

    expect(product.discountedPrice, 75);
  });

  test('menerima harga bertipe int dari JSON', () {
    final product = ProductSummary.fromJson({'id': 1, 'price': 10});

    expect(product.price, 10.0);
  });

  test('mengurai halaman produk', () {
    final page = ProductPage.fromJson({
      'products': [
        {'id': 1, 'title': 'a', 'price': 1.0},
        {'id': 2, 'title': 'b', 'price': 2.0},
      ],
      'total': 194,
      'skip': 0,
      'limit': 30,
    });

    expect(page.total, 194);
    expect(page.products, hasLength(2));
    expect(page.products.first.title, 'a');
  });

  test('halaman kosong saat field products tidak ada', () {
    final page = ProductPage.fromJson({'total': 0});

    expect(page.products, isEmpty);
  });
}
