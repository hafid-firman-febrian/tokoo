import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/components/brand_home_page.dart';
import 'package:flutter_ecommerce_app/components/category_slider.dart';
import 'package:flutter_ecommerce_app/common_widget/popular_menu.dart';
import 'package:flutter_ecommerce_app/common_widget/search_widget.dart';
import 'package:flutter_ecommerce_app/common_widget/top_promo_slider.dart';
import 'package:flutter_ecommerce_app/components/shop_home_page.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: <Widget>[
          SearchWidget(),
          TopPromoSlider(),
          PopularMenu(),
          SizedBox(
            height: 10,
            child: Container(
              color: Color(0xFFf5f6f7),
            ),
          ),
          PreferredSize(
            preferredSize: Size.fromHeight(50.0),
            child: TabBar(
              labelColor: Colors.black,
              tabs: [
                Tab(
                  text: 'Categories',
                ),
                Tab(
                  text: 'Brands',
                ),
                Tab(
                  text: 'Shops',
                )
              ], // list of tabs
            ),
          ),
          SizedBox(
            height: 10,
            child: Container(
              color: Color(0xFFf5f6f7),
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                Container(
                  color: Colors.white24,
                  child: CategoryPage(slug: 'categories/'),
                ),
                Container(
                  color: Colors.white24,
                  child: BrandHomePage(slug: 'brands/?limit=20&page=1'),
                ),
                Container(
                  color: Colors.white24,
                  child: ShopHomePage(
                    slug: 'custom/shops/?page=1&limit=15',
                  ),
                ) // class name
              ],
            ),
          ),
        ],
      ),
    );
  }
}
