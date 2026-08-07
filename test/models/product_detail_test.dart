import 'package:flutter_ecommerce_app/models/product_detail.dart';
import 'package:flutter_test/flutter_test.dart';

/// Cuplikan asli dari GET https://dummyjson.com/products/1
final Map<String, dynamic> sample = {
  'id': 1,
  'title': 'Essence Mascara Lash Princess',
  'description': 'The Essence Mascara Lash Princess is a popular mascara.',
  'category': 'beauty',
  'price': 9.99,
  'discountPercentage': 10.48,
  'rating': 2.56,
  'stock': 99,
  'tags': ['beauty', 'mascara'],
  'brand': 'Essence',
  'sku': 'BEA-ESS-ESS-001',
  'weight': 4,
  'dimensions': {'width': 15.14, 'height': 13.08, 'depth': 22.99},
  'warrantyInformation': '1 week warranty',
  'shippingInformation': 'Ships in 3-5 business days',
  'availabilityStatus': 'In Stock',
  'images': ['https://cdn.dummyjson.com/1.webp'],
  'thumbnail': 'https://cdn.dummyjson.com/thumbnail.webp',
};

void main() {
  test('mengurai detail produk', () {
    final detail = ProductDetail.fromJson(sample);

    expect(detail.id, 1);
    expect(detail.title, 'Essence Mascara Lash Princess');
    expect(detail.brand, 'Essence');
    expect(detail.sku, 'BEA-ESS-ESS-001');
    expect(detail.stock, 99);
    expect(detail.tags, ['beauty', 'mascara']);
    expect(detail.images, hasLength(1));
    expect(detail.dimensions.width, 15.14);
  });

  test('primaryImage memakai gambar pertama', () {
    final detail = ProductDetail.fromJson(sample);

    expect(detail.primaryImage, 'https://cdn.dummyjson.com/1.webp');
  });

  test('primaryImage jatuh ke thumbnail saat images kosong', () {
    final detail = ProductDetail.fromJson({...sample, 'images': <String>[]});

    expect(detail.primaryImage, 'https://cdn.dummyjson.com/thumbnail.webp');
  });

  test('mensintesis daftar spesifikasi dari field yang tersedia', () {
    final detail = ProductDetail.fromJson(sample);
    final names = detail.specifications.map((s) => s.name).toList();

    expect(names, [
      'SKU',
      'Weight',
      'Dimensions',
      'Warranty',
      'Shipping',
      'Availability',
      'Stock',
      'Rating',
    ]);
    expect(
      detail.specifications.firstWhere((s) => s.name == 'SKU').value,
      'BEA-ESS-ESS-001',
    );
    expect(
      detail.specifications.firstWhere((s) => s.name == 'Availability').value,
      'In Stock',
    );
  });

  test('bertahan terhadap JSON yang nyaris kosong', () {
    final detail = ProductDetail.fromJson({'id': 7});

    expect(detail.id, 7);
    expect(detail.title, '');
    expect(detail.images, isEmpty);
    expect(detail.primaryImage, isNull);
    expect(detail.dimensions.width, 0);
    expect(detail.specifications, hasLength(8));
  });
}
