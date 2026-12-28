import 'package:shop_app/constants.dart';
import 'package:shop_app/services/shop.dart';
import 'package:shop_app/widgets/custom_action_bar.dart';
import 'package:shop_app/widgets/image_swipe.dart';
import 'package:shop_app/widgets/loaded.dart';
import 'package:shop_app/widgets/product_size.dart';
import 'package:flutter/material.dart';

class ProductPage extends StatefulWidget {
  final String productId;
  const ProductPage({super.key, required this.productId});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  String _size = '';

  Future<void> _put(Shelf shelf, String message) async {
    await Shop.instance.put(shelf, widget.productId, _size);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Loaded(
            load: () async {
              final product = await Shop.instance.product(widget.productId);
              _size = product.sizes.firstOrNull ?? '';
              return product;
            },
            builder: (context, product) {
              return ListView(
                padding: EdgeInsets.all(0),
                children: [
                  ImageSwipe(imageList: product.images),
                  Padding(
                    padding: const EdgeInsets.only(top: 24.0, left: 24.0, right: 24.0, bottom: 4.0),
                    child: Text(product.name, style: Constants.boldHeading),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 24.0),
                    child: Text(
                      vnd(product.price),
                      style: TextStyle(
                        fontSize: 18.0,
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 24.0),
                    child: Text(product.description, style: TextStyle(fontSize: 16.0)),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 24.0),
                    child: Text("Lựa chọn Size", style: Constants.regularDarkText),
                  ),
                  ProductSize(
                    productSizes: product.sizes,
                    onSelected: (size) {
                      _size = size;
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () => _put(Shelf.saved, 'Đã lưu sản phẩm'),
                          child: Container(
                            width: 65.0,
                            height: 65.0,
                            decoration: BoxDecoration(
                              color: Color(0xFFDCDCDC),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            alignment: Alignment.center,
                            child: Image(
                              image: AssetImage("assets/images/tab_saved.png"),
                              height: 22.0,
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _put(Shelf.cart, 'Sản phẩm được thêm vào giỏ hàng'),
                            child: Container(
                              height: 65.0,
                              margin: EdgeInsets.only(left: 16.0),
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                "Thêm vào giỏ",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          CustomActionBar(hasBackArrrow: true, hasTitle: false, hasBackground: false),
        ],
      ),
    );
  }
}
