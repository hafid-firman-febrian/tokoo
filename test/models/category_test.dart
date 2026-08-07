import 'package:flutter_ecommerce_app/models/category.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('mengurai bentuk /products/categories', () {
    final category = Category.fromJson({
      'slug': 'beauty',
      'name': 'Beauty',
      'url': 'https://dummyjson.com/products/category/beauty',
    });

    expect(category.slug, 'beauty');
    expect(category.name, 'Beauty');
  });

  test('bertahan terhadap field yang hilang', () {
    final category = Category.fromJson({});

    expect(category.slug, '');
    expect(category.name, '');
  });
}
