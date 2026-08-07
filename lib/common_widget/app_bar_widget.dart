import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

import '../components/app_sign_in.dart';

PreferredSizeWidget appBarWidget(BuildContext context) {
  return AppBar(
    elevation: 0.0,
    centerTitle: true,
    title: Image.asset(
      'assets/images/ic_app_icon.png',
      width: 80,
      height: 40,
    ),
    actions: <Widget>[
      IconButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AppSignIn()),
          );
        },
        icon: const HugeIcon(
          icon: HugeIcons.strokeRoundedUser,
          color: Color(0xFF323232),
        ),
      ),
    ],
  );
}
