import 'package:flutter/material.dart';

import '../screens/product_detail_screen.dart';

class GridTilesProducts extends StatelessWidget {
  const GridTilesProducts({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.productId,
    required this.price,
  });

  final String name;
  final String imageUrl;
  final int productId;
  final double price;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(productId: productId),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.only(top: 5),
        child: Card(
          color: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
          ),
          elevation: 0,
          child: Center(
            child: Column(
              children: <Widget>[
                Image.network(
                  imageUrl,
                  width: 150,
                  height: 150,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox(width: 150, height: 150),
                ),
                Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.only(left: 10, right: 10, top: 15),
                  child: Text(
                    name.length <= 40 ? name : name.substring(0, 40),
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      color: Color(0xFF444444),
                      fontFamily: 'Roboto-Light.ttf',
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.bottomLeft,
                  padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
                  child: Text(
                    '\$ ${price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Color(0xFFf67426),
                      fontFamily: 'Roboto-Light.ttf',
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
