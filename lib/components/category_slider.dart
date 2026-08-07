import 'package:flutter/material.dart';

import '../common_widget/circular_progress.dart';
import '../common_widget/error_view.dart';
import '../common_widget/grid_tiles_category.dart';
import '../data/catalog_scope.dart';
import '../models/category.dart';
import '../models/products_query.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  Future<List<Category>>? _future;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _future ??= CatalogScope.of(context).fetchCategories();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Category>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const CircularProgress();
        }
        if (snapshot.hasError) {
          return ErrorView(message: 'Gagal memuat kategori: ${snapshot.error}');
        }

        final categories = snapshot.data ?? const <Category>[];
        return GridView.count(
          crossAxisCount: 3,
          padding: const EdgeInsets.all(1.0),
          childAspectRatio: 8.0 / 9.0,
          children: categories
              .map(
                (category) => GridTile(
                  child: GridTilesCategory(
                    name: category.name,
                    assetImage: Category.placeholderImage,
                    destination: ProductsQuery.category(category.slug),
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}
