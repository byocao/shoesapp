import 'package:flutter/material.dart';
import 'package:shop_app/constants.dart';
import 'package:shop_app/screens/product_page.dart';
import 'package:shop_app/services/shop.dart';
import 'package:shop_app/widgets/loaded.dart';
import 'package:shop_app/widgets/product_image.dart';

/// The cart or the saved products: a picture, the name, the price and the chosen size.
class ShelfList extends StatelessWidget {
  const ShelfList(this.shelf, {super.key});

  final Shelf shelf;

  @override
  Widget build(BuildContext context) {
    return Loaded(
      load: () => Shop.instance.items(shelf),
      builder: (context, items) {
        if (items.isEmpty) {
          return const Center(
            child: Text('Chưa có sản phẩm nào', style: Constants.regularDarkText),
          );
        }
        return ListView(
          padding: const EdgeInsets.only(top: 108, bottom: 12),
          children: [for (final item in items) _Row(item)],
        );
      },
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.item);

  final ShelfItem item;

  @override
  Widget build(BuildContext context) {
    final product = item.product;
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ProductPage(productId: product.id)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        child: Row(
          children: [
            SizedBox.square(
              dimension: 90,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: ProductImage(product.image),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: Constants.regularHeading),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      vnd(product.price),
                      style: Constants.regularDarkText.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  ),
                  Text('Size - ${item.size}', style: Constants.regularDarkText),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
