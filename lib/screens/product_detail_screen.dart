import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import '../common_widget/app_bar_widget.dart';
import '../common_widget/circular_progress.dart';
import '../common_widget/error_view.dart';
import '../data/catalog_scope.dart';
import '../models/product_detail.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.productId});

  final int productId;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  Future<ProductDetail>? _future;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _future ??= CatalogScope.of(context).fetchProductDetail(widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFfafafa),
      appBar: appBarWidget(context),
      body: FutureBuilder<ProductDetail>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const CircularProgress();
          }
          if (snapshot.hasError) {
            return ErrorView(message: 'Gagal memuat produk: ${snapshot.error}');
          }

          final detail = snapshot.data;
          if (detail == null) {
            return const ErrorView(message: 'Produk tidak ditemukan.');
          }
          return _DetailBody(detail: detail);
        },
      ),
      bottomNavigationBar: const _DetailBottomBar(),
    );
  }
}

class _DetailBottomBar extends StatelessWidget {
  const _DetailBottomBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 10),
      child: Row(
        children: <Widget>[
          const HugeIcon(
            icon: HugeIcons.strokeRoundedFavourite,
            color: Color(0xFF5e5e5e),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: const Color(0xFFfef2f2),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  bottomLeft: Radius.circular(10),
                ),
                side: BorderSide(color: Color(0xFFfef2f2)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
            ),
            child: Text(
              'Add to cart'.toUpperCase(),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xFFff665e),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: const Color(0xFFff665e),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
                side: BorderSide(color: Color(0xFFff665e)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
            ),
            child: Text(
              'available at shops'.toUpperCase(),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xFFFFFFFF),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.detail});

  final ProductDetail detail;

  static const TextStyle _label = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Color(0xFF565656),
  );

  @override
  Widget build(BuildContext context) {
    final image = detail.primaryImage;

    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          if (image != null)
            Image.network(
              image,
              fit: BoxFit.fill,
              errorBuilder: (context, error, stackTrace) =>
                  const SizedBox(height: 200),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                final expected = loadingProgress.expectedTotalBytes;
                return Center(
                  child: CircularProgressIndicator(
                    value: expected != null
                        ? loadingProgress.cumulativeBytesLoaded / expected
                        : null,
                  ),
                );
              },
            ),
          const SizedBox(height: 10),
          _row('SKU'.toUpperCase(), detail.sku, valueColor: const Color(0xFFfd0100)),
          const SizedBox(height: 10),
          _priceRow(),
          const SizedBox(height: 10),
          _block('Description', Text(
            detail.description,
            textAlign: TextAlign.justify,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Color(0xFF4c4c4c),
            ),
          )),
          const SizedBox(height: 10),
          _block('Specification', Column(
            children: detail.specifications
                .map(
                  (spec) => SizedBox(
                    height: 30,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          spec.name,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF444444),
                          ),
                        ),
                        Text(
                          spec.value,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF212121),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          )),
        ],
      ),
    );
  }

  Widget _row(String label, String value, {Color? valueColor}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      color: const Color(0xFFFFFFFF),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(label, style: _label),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: valueColor ?? const Color(0xFF565656),
            ),
          ),
          const HugeIcon(
            icon: HugeIcons.strokeRoundedArrowRight01,
            color: Color(0xFF999999),
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _priceRow() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      color: const Color(0xFFFFFFFF),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text('Price'.toUpperCase(), style: _label),
          Text(
            '\$ ${detail.price.toStringAsFixed(2)}',
            style: const TextStyle(
              color: Color(0xFFf67426),
              fontFamily: 'Roboto-Light.ttf',
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _block(String title, Widget child) {
    return Container(
      alignment: Alignment.topLeft,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      color: const Color(0xFFFFFFFF),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, textAlign: TextAlign.left, style: _label),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }
}
