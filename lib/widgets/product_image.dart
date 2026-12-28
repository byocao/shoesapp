import 'package:flutter/material.dart';

/// A product's picture from the network, with a quiet placeholder when it cannot be loaded.
class ProductImage extends StatelessWidget {
  const ProductImage(this.url, {super.key});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stack) => const ColoredBox(
        color: Color(0xFFF2F2F2),
        child: Center(child: Icon(Icons.image_not_supported_outlined, color: Colors.black38)),
      ),
    );
  }
}
