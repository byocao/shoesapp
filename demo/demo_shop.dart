import 'dart:async';

import 'package:shop_app/services/shop.dart';

/// The shop with no server: made-up products, and lists that last until the page is reloaded.
class DemoShop implements Shop {
  bool _in = true;
  final _signedIn = StreamController<bool>.broadcast();
  final _counts = StreamController<int>.broadcast();
  final _shelves = {for (final shelf in Shelf.values) shelf: <String, String>{}};

  @override
  Stream<bool> get signedIn async* {
    yield _in;
    yield* _signedIn.stream;
  }

  void _set(bool value) => _signedIn.add(_in = value);

  @override
  Future<String?> signIn(String email, String password) async {
    if (!email.contains('@')) return 'Email không hợp lệ.';
    _set(true);
    return null;
  }

  @override
  Future<String?> register(String email, String password) => signIn(email, password);

  @override
  Future<void> signOut() async => _set(false);

  @override
  Future<List<Product>> products() async => _products;

  @override
  Future<List<Product>> search(String text) async => [
    for (final product in _products)
      if (product.name.toLowerCase().startsWith(text.toLowerCase())) product,
  ];

  @override
  Future<Product> product(String id) async => _products.firstWhere((product) => product.id == id);

  @override
  Future<void> put(Shelf shelf, String productId, String size) async {
    _shelves[shelf]![productId] = size;
    _counts.add(_shelves[Shelf.cart]!.length);
  }

  @override
  Future<List<ShelfItem>> items(Shelf shelf) async => [
    for (final MapEntry(key: id, value: size) in _shelves[shelf]!.entries)
      (product: await product(id), size: size),
  ];

  @override
  Stream<int> get cartCount async* {
    yield _shelves[Shelf.cart]!.length;
    yield* _counts.stream;
  }
}

Product _shoe(String id, String name, int price, List<String> sizes, String description) => Product(
  id: id,
  name: name,
  price: price,
  sizes: sizes,
  description: description,
  images: ['demo/$id.png', 'demo/$id-2.png'], // drawn for the demo, not photos of real shoes
);

final _products = [
  _shoe('runner', 'Byo Runner', 1290000, [
    '39',
    '40',
    '41',
    '42',
  ], 'Giày chạy bộ nhẹ, đế êm, hợp chạy mỗi sáng.'),
  _shoe('court', 'Byo Court', 1490000, [
    '38',
    '39',
    '40',
    '41',
  ], 'Kiểu sân bóng rổ cổ điển, thân trắng và gót xanh.'),
  _shoe('canvas', 'Byo Canvas', 790000, [
    '36',
    '37',
    '38',
    '39',
    '40',
  ], 'Giày vải cổ cao, dễ phối đồ, giặt được.'),
  _shoe('trail', 'Byo Trail', 1890000, [
    '40',
    '41',
    '42',
    '43',
  ], 'Đế bám cho đường mòn, thân giày chống nước nhẹ.'),
  _shoe('street', 'Byo Street', 1690000, [
    '39',
    '40',
    '41',
    '42',
  ], 'Cổ cao màu đen, điểm tím, đi phố hằng ngày.'),
];
