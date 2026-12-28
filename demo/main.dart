// The online demo: the same screens on made-up products, with no Firebase behind them.
//
//   flutter run -d chrome -t demo/main.dart
import 'package:flutter/material.dart';
import 'package:shop_app/main.dart';
import 'package:shop_app/screens/landing_page.dart';
import 'package:shop_app/services/shop.dart';

import 'demo_shop.dart';
import 'phone_frame.dart';

void main() {
  Shop.instance = DemoShop();
  runApp(const PhoneFrame(child: MyApp(home: SignInGate())));
}
