import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import '../models/products_query.dart';
import '../screens/products_screen.dart';

class GridTilesCategory extends StatelessWidget {
  const GridTilesCategory({
    super.key,
    required this.name,
    this.imageUrl,
    this.assetImage,
    this.destination,
  }) : assert(
          imageUrl != null || assetImage != null,
          'Tepat satu sumber gambar wajib diisi',
        );

  final String name;

  /// Gambar jarak jauh. Diabaikan bila [assetImage] terisi.
  final String? imageUrl;

  /// Aset lokal, dipakai kategori karena DummyJSON tidak menyediakan gambarnya.
  final String? assetImage;

  /// Daftar produk yang dibuka saat ditekan. Null berarti tidak dapat ditekan.
  final ProductsQuery? destination;

  @override
  Widget build(BuildContext context) {
    final target = destination;

    return InkWell(
      onTap: target == null
          ? null
          : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ProductsScreen(name: name, query: target),
                ),
              );
            },
      child: Card(
        color: Colors.white,
        elevation: 0,
        child: Center(
          child: Column(
            children: <Widget>[
              SizedBox(
                width: 100,
                height: 100,
                child: assetImage != null
                    ? Image.asset(assetImage!, width: 100, height: 100)
                    : Image.network(
                        imageUrl!,
                        width: 100,
                        height: 100,
                        errorBuilder: (context, error, stackTrace) =>
                            const HugeIcon(
                          icon: HugeIcons.strokeRoundedImageNotFound01,
                          color: Color(0xFF999999),
                          size: 40,
                        ),
                      ),
              ),
              Text(
                name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF000000),
                  fontFamily: 'Roboto-Light.ttf',
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
