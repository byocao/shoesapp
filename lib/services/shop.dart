/// What the screens ask of the shop. [FirebaseShop] is the real one; the online demo keeps everything in memory.
abstract class Shop {
  /// The shop in use, set before the first screen that needs it.
  static late Shop instance;

  /// Whether someone is signed in, now and at every change.
  Stream<bool> get signedIn;

  /// These two return what to tell the person when it did not work, or null when it did.
  Future<String?> signIn(String email, String password);
  Future<String?> register(String email, String password);
  Future<void> signOut();

  Future<List<Product>> products();

  /// Products whose name starts with [text], whatever its case.
  Future<List<Product>> search(String text);
  Future<Product> product(String id);

  Future<void> put(Shelf shelf, String productId, String size);
  Future<List<ShelfItem>> items(Shelf shelf);
  Stream<int> get cartCount;
}

/// The two lists each person has. The names are the Firestore collections.
enum Shelf {
  cart('Cart'),
  saved('Saved');

  const Shelf(this.collection);
  final String collection;
}

typedef ShelfItem = ({Product product, String size});

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.images,
    required this.sizes,
  });

  Product.fromMap(this.id, Map<String, dynamic> data)
    : name = '${data['name']}',
      price = data['price'] as Object?,
      description = '${data['desc'] ?? ''}',
      images = [for (final image in data['images'] as List? ?? const []) '$image'],
      sizes = [for (final size in data['size'] as List? ?? const []) '$size'];

  final String id;
  final String name;

  /// As stored: a number, or a number in text.
  final Object? price;
  final String description;
  final List<String> images;
  final List<String> sizes;

  String get image => images.isEmpty ? '' : images.first;
}
