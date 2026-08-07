import 'package:flutter_ecommerce_app/models/brand.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('membuang produk tanpa merek', () {
    final brands = Brand.deriveFrom([
      {'brand': 'Apple', 'thumbnail': 'a.webp'},
      {'thumbnail': 'b.webp'},
      {'brand': null, 'thumbnail': 'c.webp'},
      {'brand': '   ', 'thumbnail': 'd.webp'},
    ]);

    expect(brands.map((b) => b.name), ['Apple']);
  });

  test('menghasilkan merek unik dan memakai thumbnail produk pertama', () {
    final brands = Brand.deriveFrom([
      {'brand': 'Apple', 'thumbnail': 'pertama.webp'},
      {'brand': 'Apple', 'thumbnail': 'kedua.webp'},
    ]);

    expect(brands, hasLength(1));
    expect(brands.single.imageUrl, 'pertama.webp');
  });

  test('mengurutkan merek menurut abjad', () {
    final brands = Brand.deriveFrom([
      {'brand': 'Zara', 'thumbnail': ''},
      {'brand': 'Apple', 'thumbnail': ''},
      {'brand': 'Beats', 'thumbnail': ''},
    ]);

    expect(brands.map((b) => b.name), ['Apple', 'Beats', 'Zara']);
  });

  test('mengabaikan entri yang bukan objek', () {
    final brands = Brand.deriveFrom(['bukan objek', 42, null]);

    expect(brands, isEmpty);
  });

  test('memangkas spasi di sekitar nama merek', () {
    final brands = Brand.deriveFrom([
      {'brand': '  Apple  ', 'thumbnail': ''},
    ]);

    expect(brands.single.name, 'Apple');
  });
}
