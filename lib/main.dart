import 'package:flutter/material.dart';
import 'package:shop_app/screens/landing_page.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.home});

  /// Where the app starts; the Firebase landing page unless told otherwise.
  final Widget? home;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFFFF1E00),
          secondary: Color(0xFFFF1E00),
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: home ?? LandingPage(),
    );
  }
}
