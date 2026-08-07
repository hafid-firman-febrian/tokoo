import 'package:flutter/material.dart';

import '../common_widget/app_bar_widget.dart';
import '../common_widget/circular_progress.dart';
import '../common_widget/error_view.dart';
import '../common_widget/grid_tiles_products.dart';
import '../data/catalog_scope.dart';
import '../models/product_summary.dart';
import '../models/products_query.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key, required this.name, required this.query});

  final String name;
  final ProductsQuery query;

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  Future<ProductPage>? _future;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _future ??= CatalogScope.of(context).fetchProducts(
      categorySlug: widget.query.categorySlug,
      query: widget.query.searchQuery,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarWidget(context),
      body: Container(
        alignment: Alignment.topLeft,
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: FutureBuilder<ProductPage>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const CircularProgress();
            }
            if (snapshot.hasError) {
              return ErrorView(
                message: 'Gagal memuat produk: ${snapshot.error}',
              );
            }

            final products = snapshot.data?.products ?? const <ProductSummary>[];
            if (products.isEmpty) {
              return const ErrorView(message: 'Tidak ada produk di sini.');
            }

            return GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(1.0),
              childAspectRatio: 8.0 / 12.0,
              children: products
                  .map(
                    (product) => GridTile(
                      child: GridTilesProducts(
                        name: product.title,
                        imageUrl: product.thumbnail,
                        productId: product.id,
                        price: product.price,
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ),
    );
  }
}
