import 'package:flutter/material.dart';

import '../common_widget/circular_progress.dart';
import '../common_widget/error_view.dart';
import '../common_widget/grid_tiles_category.dart';
import '../data/catalog_scope.dart';
import '../models/brand.dart';
import '../models/products_query.dart';

class BrandHomePage extends StatefulWidget {
  const BrandHomePage({super.key});

  @override
  State<BrandHomePage> createState() => _BrandHomePageState();
}

class _BrandHomePageState extends State<BrandHomePage> {
  Future<List<Brand>>? _future;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _future ??= CatalogScope.of(context).fetchBrands();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Brand>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const CircularProgress();
        }
        if (snapshot.hasError) {
          return ErrorView(message: 'Gagal memuat merek: ${snapshot.error}');
        }

        final brands = snapshot.data ?? const <Brand>[];
        return GridView.count(
          crossAxisCount: 3,
          padding: const EdgeInsets.all(1.0),
          childAspectRatio: 8.0 / 9.0,
          children: brands
              .map(
                (brand) => GridTile(
                  child: GridTilesCategory(
                    name: brand.name,
                    imageUrl: brand.imageUrl,
                    destination: ProductsQuery.search(brand.name),
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}
