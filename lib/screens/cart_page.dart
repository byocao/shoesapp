import 'package:flutter/material.dart';
import 'package:shop_app/services/shop.dart';
import 'package:shop_app/widgets/custom_action_bar.dart';
import 'package:shop_app/widgets/shelf_list.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Stack(
        children: [
          ShelfList(Shelf.cart),
          CustomActionBar(hasBackArrrow: true, title: 'Giỏ hàng'),
        ],
      ),
    );
  }
}
