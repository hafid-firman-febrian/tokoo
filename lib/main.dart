import 'package:flutter/material.dart';

import 'common_widget/app_bar_widget.dart';
import 'common_widget/bottom_nav_bar_widget.dart';
import 'common_widget/drawer_widget.dart';
import 'data/catalog_repository.dart';
import 'data/catalog_scope.dart';
import 'screens/home_screen.dart';
import 'screens/shopping_cart_screen.dart';
import 'screens/wish_list_screen.dart';

void main() => runApp(MyApp(repository: HttpCatalogRepository()));

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.repository});

  final CatalogRepository repository;

  @override
  Widget build(BuildContext context) {
    return CatalogScope(
      repository: repository,
      child: MaterialApp(
        home: const MyHomePage(),
        theme: ThemeData(
          fontFamily: 'Roboto',
          primaryColor: Colors.white,
          primaryColorDark: Colors.white,
          scaffoldBackgroundColor: Colors.white,
        ),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _currentIndex = 0;

  static const List<Widget> _screens = <Widget>[
    HomeScreen(),
    WishListScreen(),
    ShoppingCartScreen(),
    HomeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: appBarWidget(context),
        drawer: const DrawerWidget(),
        body: IndexedStack(index: _currentIndex, children: _screens),
        bottomNavigationBar: BottomNavBarWidget(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
        ),
      ),
    );
  }
}
