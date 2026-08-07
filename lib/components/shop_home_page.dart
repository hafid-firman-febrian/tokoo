import 'package:flutter/material.dart';

import '../common_widget/circular_progress.dart';
import '../common_widget/error_view.dart';
import '../common_widget/grid_tiles_category.dart';
import '../data/catalog_scope.dart';
import '../models/shop.dart';

class ShopHomePage extends StatefulWidget {
  const ShopHomePage({super.key});

  @override
  State<ShopHomePage> createState() => _ShopHomePageState();
}

class _ShopHomePageState extends State<ShopHomePage> {
  Future<List<Shop>>? _future;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _future ??= CatalogScope.of(context).fetchShops();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Shop>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const CircularProgress();
        }
        if (snapshot.hasError) {
          return ErrorView(message: 'Gagal memuat toko: ${snapshot.error}');
        }

        final shops = snapshot.data ?? const <Shop>[];
        return GridView.count(
          crossAxisCount: 3,
          padding: const EdgeInsets.all(1.0),
          childAspectRatio: 8.0 / 9.0,
          children: shops
              .map(
                (shop) => GridTile(
                  // destination sengaja dikosongkan: DummyJSON tidak punya
                  // relasi toko ke produk, jadi tile ini tidak dapat ditekan.
                  child: GridTilesCategory(
                    name: shop.shopName,
                    imageUrl: shop.imageUrl,
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}
