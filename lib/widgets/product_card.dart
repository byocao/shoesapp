import 'package:shop_app/constants.dart';
import 'package:shop_app/screens/product_page.dart';
import 'package:shop_app/services/shop.dart';
import 'package:flutter/material.dart';
import 'package:shop_app/widgets/product_image.dart';

class ProductCard extends StatelessWidget {
  const ProductCard(this.product, {super.key});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProductPage(productId: product.id)),
        );
      },
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.0)),
        height: 350.0,
        margin: EdgeInsets.symmetric(vertical: 12.0, horizontal: 24.0),
        child: Stack(
          children: [
            SizedBox(
              height: 350.0,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: ProductImage(product.image),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        product.name,
                        style: Constants.regularHeading,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      vnd(product.price),
                      style: TextStyle(
                        fontSize: 18.0,
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
