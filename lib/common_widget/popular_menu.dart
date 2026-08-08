import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class PopularMenu extends StatelessWidget {
  const PopularMenu({super.key});

  static const double _height = 55.0;
  static const double _fontSize = 13;
  static const String _fontFamily = 'Roboto-Light.ttf';

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          _MenuEntry(
            icon: HugeIcons.strokeRoundedBank,
            color: Color(0xFFAB436B),
            label: 'Popular',
          ),
          _MenuEntry(
            icon: HugeIcons.strokeRoundedClock01,
            color: Color(0xFFC1A17C),
            label: 'Flash Sell',
          ),
          _MenuEntry(
            icon: HugeIcons.strokeRoundedTruckDelivery,
            color: Color(0xFF5EB699),
            label: 'Tokoo Store',
          ),
          _MenuEntry(
            icon: HugeIcons.strokeRoundedGift,
            color: Color(0xFF4D9DA7),
            label: 'Voucher',
          ),
        ],
      ),
    );
  }
}

class _MenuEntry extends StatelessWidget {
  const _MenuEntry({
    required this.icon,
    required this.color,
    required this.label,
  });

  final List<List<dynamic>> icon;
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          height: PopularMenu._height,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFF2F3F7),
          ),
          child: RawMaterialButton(
            onPressed: () {},
            shape: const CircleBorder(),
            child: HugeIcon(icon: icon, color: color),
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF969696),
            fontFamily: PopularMenu._fontFamily,
            fontSize: PopularMenu._fontSize,
          ),
        ),
      ],
    );
  }
}
