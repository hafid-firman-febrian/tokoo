import 'package:flutter/material.dart';

import '../common_widget/popular_menu.dart';
import '../common_widget/search_widget.dart';
import '../common_widget/top_promo_slider.dart';
import '../components/brand_home_page.dart';
import '../components/category_slider.dart';
import '../components/shop_home_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: <Widget>[
          const SearchWidget(),
          const TopPromoSlider(),
          const PopularMenu(),
          SizedBox(height: 10, child: Container(color: const Color(0xFFf5f6f7))),
          const PreferredSize(
            preferredSize: Size.fromHeight(50.0),
            child: TabBar(
              labelColor: Colors.black,
              tabs: [
                Tab(text: 'Categories'),
                Tab(text: 'Brands'),
                Tab(text: 'Shops'),
              ],
            ),
          ),
          SizedBox(height: 10, child: Container(color: const Color(0xFFf5f6f7))),
          const Expanded(
            child: TabBarView(
              children: [
                ColoredBox(color: Colors.white24, child: CategoryPage()),
                ColoredBox(color: Colors.white24, child: BrandHomePage()),
                ColoredBox(color: Colors.white24, child: ShopHomePage()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
