import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/common_widget/circular_progress.dart';
import 'package:flutter_ecommerce_app/common_widget/error_view.dart';
import 'package:flutter_ecommerce_app/data/catalog_repository.dart';
import 'package:flutter_ecommerce_app/data/catalog_scope.dart';
import 'package:flutter_ecommerce_app/models/brand.dart';
import 'package:flutter_ecommerce_app/models/category.dart';
import 'package:flutter_ecommerce_app/models/product_detail.dart';
import 'package:flutter_ecommerce_app/models/product_summary.dart';
import 'package:flutter_ecommerce_app/models/products_query.dart';
import 'package:flutter_ecommerce_app/models/shop.dart';
import 'package:flutter_ecommerce_app/screens/products_screen.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeCatalogRepository implements CatalogRepository {
  FakeCatalogRepository({this.page, this.error});

  final ProductPage? page;
  final Object? error;

  @override
  Future<ProductPage> fetchProducts({
    String? categorySlug,
    String? query,
    int limit = 20,
    int skip = 0,
  }) async {
    if (error != null) throw error!;
    return page ?? const ProductPage(products: [], total: 0);
  }

  @override
  Future<List<Brand>> fetchBrands() async => const [];

  @override
  Future<List<Category>> fetchCategories() async => const [];

  @override
  Future<ProductDetail> fetchProductDetail(int id) =>
      throw UnimplementedError();

  @override
  Future<List<Shop>> fetchShops({int limit = 15}) async => const [];
}

Widget wrap(CatalogRepository repository) {
  return CatalogScope(
    repository: repository,
    child: const MaterialApp(
      home: ProductsScreen(
        name: 'Beauty',
        query: ProductsQuery.category('beauty'),
      ),
    ),
  );
}

void main() {
  testWidgets('menampilkan indikator muat lalu daftar produk', (tester) async {
    await tester.pumpWidget(
      wrap(
        FakeCatalogRepository(
          page: const ProductPage(
            total: 1,
            products: [
              ProductSummary(
                id: 1,
                title: 'Essence Mascara',
                thumbnail: '',
                price: 9.99,
                discountPercentage: 0,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.byType(CircularProgress), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text('Essence Mascara'), findsOneWidget);
    expect(find.textContaining('9.99'), findsOneWidget);
  });

  testWidgets('menampilkan ErrorView saat pengambilan gagal', (tester) async {
    await tester.pumpWidget(
      wrap(FakeCatalogRepository(error: Exception('boom'))),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ErrorView), findsOneWidget);
    expect(find.textContaining('Gagal memuat produk'), findsOneWidget);
  });
}
