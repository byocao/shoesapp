import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shop_app/services/shop.dart';

class FirebaseShop implements Shop {
  FirebaseShop({FirebaseAuth? auth, FirebaseFirestore? firestore})
    : _auth = auth ?? FirebaseAuth.instance,
      _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _products => _firestore.collection('Products');

  CollectionReference<Map<String, dynamic>> _shelf(Shelf shelf) =>
      _firestore.collection('Users').doc(_auth.currentUser!.uid).collection(shelf.collection);

  @override
  Stream<bool> get signedIn => _auth.authStateChanges().map((user) => user != null);

  @override
  Future<String?> signIn(String email, String password) =>
      _try(() => _auth.signInWithEmailAndPassword(email: email, password: password));

  @override
  Future<String?> register(String email, String password) =>
      _try(() => _auth.createUserWithEmailAndPassword(email: email, password: password));

  @override
  Future<void> signOut() => _auth.signOut();

  Future<String?> _try(Future<Object?> Function() action) async {
    try {
      await action();
      return null;
    } on FirebaseAuthException catch (e) {
      return switch (e.code) {
        'invalid-credential' ||
        'wrong-password' ||
        'user-not-found' => 'Email hoặc mật khẩu không đúng.',
        'invalid-email' => 'Email không hợp lệ.',
        'weak-password' => 'Mật khẩu được cung cấp quá yếu.',
        'email-already-in-use' => 'Email đã tồn tại.',
        _ => e.message ?? e.code,
      };
    } catch (e) {
      return '$e';
    }
  }

  List<Product> _all(QuerySnapshot<Map<String, dynamic>> found) => [
    for (final doc in found.docs) Product.fromMap(doc.id, doc.data()),
  ];

  @override
  Future<List<Product>> products() async => _all(await _products.get());

  @override
  Future<List<Product>> search(String text) async {
    final start = text.toLowerCase();
    return _all(
      await _products.orderBy('search_string').startAt([start]).endAt(['$start\uf8ff']).get(),
    );
  }

  @override
  Future<Product> product(String id) async {
    final doc = await _products.doc(id).get();
    final data = doc.data();
    if (data == null) throw StateError('Sản phẩm không còn nữa.');
    return Product.fromMap(doc.id, data);
  }

  @override
  Future<void> put(Shelf shelf, String productId, String size) =>
      _shelf(shelf).doc(productId).set({'size': size});

  @override
  Future<List<ShelfItem>> items(Shelf shelf) async {
    final docs = (await _shelf(shelf).get()).docs;
    final found = await Future.wait([for (final doc in docs) _products.doc(doc.id).get()]);
    return [
      for (final (i, doc) in found.indexed)
        // a product taken out of the shop leaves the list too
        if (doc.data() case final data?)
          (product: Product.fromMap(doc.id, data), size: '${docs[i].data()['size']}'),
    ];
  }

  @override
  Stream<int> get cartCount => _shelf(Shelf.cart).snapshots().map((cart) => cart.docs.length);
}
