import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class BottomNavBarWidget extends StatelessWidget {
  const BottomNavBarWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      selectedItemColor: const Color(0xFFAA292E),
      unselectedItemColor: const Color(0xFF545454),
      onTap: onTap,
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: HugeIcon(icon: HugeIcons.strokeRoundedHome01),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: HugeIcon(icon: HugeIcons.strokeRoundedFavourite),
          label: 'Wish List',
        ),
        BottomNavigationBarItem(
          icon: HugeIcon(icon: HugeIcons.strokeRoundedShoppingBag01),
          label: 'Cart',
        ),
        BottomNavigationBarItem(
          icon: HugeIcon(icon: HugeIcons.strokeRoundedDashboardCircle),
          label: 'Dashboard',
        ),
      ],
    );
  }
}
