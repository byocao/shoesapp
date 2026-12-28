import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shop_app/constants.dart';
import 'package:shop_app/main.dart';
import 'package:shop_app/screens/landing_page.dart';
import 'package:shop_app/services/firebase_shop.dart';
import 'package:shop_app/services/shop.dart';
import 'package:shop_app/widgets/bottom_tabs.dart';

import '../demo/demo_shop.dart';

/// The real shop on a Firebase kept in memory, with the demo's products.
Future<Shop> firebaseShop() async {
  final firestore = FakeFirebaseFirestore();
  for (final product in await DemoShop().products()) {
    await firestore.collection('Products').doc(product.id).set({
      'name': product.name,
      'price': product.price,
      'desc': product.description,
      'images': product.images,
      'size': product.sizes,
      'search_string': product.name.toLowerCase(),
    });
  }
  return FirebaseShop(
    firestore: firestore,
    auth: MockFirebaseAuth(signedIn: true, mockUser: MockUser(uid: 'someone')),
  );
}

/// Opens [open]'s shop inside the test, so its answers follow the test's clock.
Future<void> openShop(WidgetTester tester, Future<Shop> Function() open) async {
  Shop.instance = await open();
  tester.view.physicalSize = const Size(420, 1800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MyApp(home: SignInGate()));
  await tester.pumpAndSettle();
}

/// The n-th button of the bar at the bottom.
Finder tab(int n) =>
    find.descendant(of: find.byType(BottomTabs), matching: find.byType(GestureDetector)).at(n);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  test('prices read like Vietnamese prices', () {
    expect(vnd(1290000), '1.290.000 đ');
    expect(vnd('790000'), '790.000 đ');
    expect(vnd('Liên hệ'), 'Liên hệ đ');
  });

  journeys('Firebase', firebaseShop);
  journeys('demo', () async => DemoShop());
}

void journeys(String name, Future<Shop> Function() open) => group(name, () {
  testWidgets('home lists the products with their prices', (tester) async {
    await openShop(tester, open);
    expect(find.text('Byo Runner'), findsOneWidget);
    expect(find.text('1.290.000 đ'), findsOneWidget);
  });

  testWidgets('the chosen size goes into the cart, and the cart shows it', (tester) async {
    await openShop(tester, open);
    await tester.tap(find.text('Byo Runner'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('41'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Thêm vào giỏ'));
    await tester.pumpAndSettle();
    final cart = await Shop.instance.items(Shelf.cart);
    expect([for (final item in cart) (item.product.id, item.size)], [('runner', '41')]);
    expect(await Shop.instance.items(Shelf.saved), isEmpty);

    await tester.tap(find.text('1')); // the counter on the cart button
    await tester.pumpAndSettle();
    expect(find.text('Giỏ hàng'), findsOneWidget);
    expect(find.text('Size - 41'), findsOneWidget);
  });

  testWidgets('search finds products by the start of their name', (tester) async {
    await openShop(tester, open);
    await tester.tap(tab(1));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Byo C');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('Byo Court'), findsOneWidget);
    expect(find.text('Byo Canvas'), findsOneWidget);
    expect(find.text('Byo Runner'), findsNothing);
  });

  testWidgets('signing out leads to the sign-in page', (tester) async {
    await openShop(tester, open);
    await tester.tap(tab(3));
    await tester.pumpAndSettle();
    expect(find.text('Đăng nhập'), findsOneWidget);
  });
});
