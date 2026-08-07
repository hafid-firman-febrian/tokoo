import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import '../components/app_sign_in.dart';
import '../main.dart';
import '../screens/wish_list_screen.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.65,
      child: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            _createDrawerHeader(),
            _createDrawerItem(
              icon: const HugeIcon(
                icon: HugeIcons.strokeRoundedHome01,
                color: Color(0xFF808080),
              ),
              text: 'Home',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MyHomePage()),
              ),
            ),
            _createDrawerItem(
              icon: const HugeIcon(
                icon: HugeIcons.strokeRoundedUser,
                color: Color(0xFF808080),
              ),
              text: 'Sign In',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AppSignIn()),
              ),
            ),
            _createDrawerItem(
              icon: const HugeIcon(
                icon: HugeIcons.strokeRoundedFavourite,
                color: Color(0xFF808080),
              ),
              text: 'Wish List',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const WishListScreen()),
              ),
            ),
            _createDrawerItem(
              icon: const HugeIcon(
                icon: HugeIcons.strokeRoundedCall,
                color: Color(0xFF808080),
              ),
              text: 'Contact Us',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EmptyWishListScreen(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _createDrawerHeader() {
  return DrawerHeader(
    margin: EdgeInsets.zero,
    padding: EdgeInsets.zero,
    child: Stack(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Image.asset(
              'assets/images/ic_app_icon.png',
              width: 130,
              height: 130,
            ),
          ),
        ),
        const Positioned(
          bottom: 12.0,
          left: 16.0,
          child: Text(
            "Developed for learing purpose by 'TARIKUL'",
            style: TextStyle(
              color: Color(0xFF545454),
              fontSize: 10.0,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _createDrawerItem({
  required Widget icon,
  required String text,
  required GestureTapCallback onTap,
}) {
  return ListTile(
    title: Row(
      children: <Widget>[
        icon,
        Padding(
          padding: const EdgeInsets.only(left: 15.0),
          child: Text(text, style: const TextStyle(color: Color(0xFF484848))),
        ),
      ],
    ),
    onTap: onTap,
  );
}
