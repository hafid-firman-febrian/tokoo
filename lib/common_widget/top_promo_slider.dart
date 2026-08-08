import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class TopPromoSlider extends StatelessWidget {
  const TopPromoSlider({super.key});

  static const List<String> _images = <String>[
    'assets/images/promotion__one.png',
    'assets/images/promotion_two.png',
    'assets/images/promotion_three.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: CarouselSlider(
        options: CarouselOptions(
          height: 150.0,
          viewportFraction: 1.0,
          autoPlay: true,
        ),
        items: _images
            .map(
              (path) => ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  path,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
