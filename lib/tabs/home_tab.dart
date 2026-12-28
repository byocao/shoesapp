import 'package:flutter/material.dart';
import 'package:shop_app/services/shop.dart';
import 'package:shop_app/widgets/custom_action_bar.dart';
import 'package:shop_app/widgets/loaded.dart';
import 'package:shop_app/widgets/product_card.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Loaded(
          load: () => Shop.instance.products(),
          builder: (context, products) => ListView(
            padding: const EdgeInsets.only(top: 108, bottom: 12),
            children: [for (final product in products) ProductCard(product)],
          ),
        ),
        const CustomActionBar(title: 'Trang chủ'),
      ],
    );
  }
}
