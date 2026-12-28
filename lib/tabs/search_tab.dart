import 'package:flutter/material.dart';
import 'package:shop_app/constants.dart';
import 'package:shop_app/services/shop.dart';
import 'package:shop_app/widgets/custom_input.dart';
import 'package:shop_app/widgets/loaded.dart';
import 'package:shop_app/widgets/product_card.dart';

class SearchTab extends StatefulWidget {
  const SearchTab({super.key});

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  String _text = '';

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (_text.isEmpty)
          const Center(child: Text('Kết quả tìm kiếm', style: Constants.regularDarkText))
        else
          Loaded(
            key: ValueKey(_text), // another search starts over
            load: () => Shop.instance.search(_text),
            builder: (context, products) => products.isEmpty
                ? const Center(
                    child: Text('Không tìm thấy sản phẩm nào', style: Constants.regularDarkText),
                  )
                : ListView(
                    padding: const EdgeInsets.only(top: 128, bottom: 12),
                    children: [for (final product in products) ProductCard(product)],
                  ),
          ),
        Padding(
          padding: const EdgeInsets.only(top: 45),
          child: CustomInput(
            hintText: 'Tìm kiếm ở đây...',
            textInputAction: TextInputAction.search,
            onSubmitted: (value) => setState(() => _text = value.trim()),
          ),
        ),
      ],
    );
  }
}
