import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shop_app/constants.dart';
import 'package:shop_app/screens/home_page.dart';
import 'package:shop_app/screens/login_page.dart';
import 'package:shop_app/services/firebase_shop.dart';
import 'package:shop_app/services/shop.dart';

/// Starts Firebase, then hands over to [SignInGate].
class LandingPage extends StatelessWidget {
  LandingPage({super.key});

  final Future<void> _initialization = Firebase.initializeApp().then((_) {
    Shop.instance = FirebaseShop();
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _initialization,
      builder: (context, snapshot) {
        if (snapshot.hasError) return _Message('Lỗi: ${snapshot.error}');
        if (snapshot.connectionState == ConnectionState.done) return const SignInGate();
        return const _Message('Khởi tạo ứng dụng...');
      },
    );
  }
}

/// The shop for someone signed in, the sign-in page for everyone else. Follows sign-ins and sign-outs live.
class SignInGate extends StatelessWidget {
  const SignInGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: Shop.instance.signedIn,
      builder: (context, snapshot) {
        if (snapshot.hasError) return _Message('Lỗi: ${snapshot.error}');
        if (snapshot.connectionState != ConnectionState.active) {
          return const _Message('Kiểm tra xác thực...');
        }
        return snapshot.data! ? HomePage() : LoginPage();
      },
    );
  }
}

class _Message extends StatelessWidget {
  const _Message(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(text, style: Constants.regularHeading, textAlign: TextAlign.center),
        ),
      ),
    );
  }
}
