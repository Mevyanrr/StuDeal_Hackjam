import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:studeal/models/products_model.dart';
import 'package:studeal/models/user_model.dart';

class FirestoreService {
  //Koleksi di FIRESTORE FSKDJFOIE
  final CollectionReference _userCollection = FirebaseFirestore.instance
      .collection('users');

  final CollectionReference _productCollection = FirebaseFirestore.instance
      .collection('products');

  final CollectionReference _cartCollection = FirebaseFirestore.instance
      .collection('carts'); //plis pusing bgtttt gilak

  //USER
  Future<void> saveUser(UserModel user) async {
    await _userCollection.doc(user.uid).set(user.toMap());
  }

  /// Ambil data user (null kalau tidak ada)
  Future<UserModel?> getUser(String uid) async {
    final snapshot = await _userCollection.doc(uid).get();
    if (!snapshot.exists) return null;
    return UserModel.fromMap(snapshot.data() as Map<String, dynamic>);
  }

  Future<UserModel> getUserById(String uid) async {
    final snapshot = await _userCollection.doc(uid).get();
    return UserModel.fromMap(snapshot.data() as Map<String, dynamic>);
  }

  //PRODUK
  Future<void> addProduct(ProductModel product) async {
    final data = product.toMap();
    data["isCheckout"] = false; //defaultnya
    await _productCollection.add(data);
  }

  /// Ambil semua produk yang belum checkout
  Stream<List<ProductModel>> getProducts() {
    return _productCollection
        .where("isCheckout", isEqualTo: false)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;

            //kalao ischeckout nggak ada
            if (!data.containsKey("isCheckout")) {
              data["isCheckout"] = false;
            }

            return ProductModel.fromMap(data, id: doc.id);
          }).toList(),
        );
  }

  //CART
  Future<String?> addToCart({
    required String userId,
    required String productId,
    required String title,
    required String imageUrl,
    required String price,
  }) async {
    final existing = await _cartCollection
        .where("userId", isEqualTo: userId)
        .where("productId", isEqualTo: productId)
        .get();

    if (existing.docs.isNotEmpty) {
      return "Udah di keranjang";
    }

    await _cartCollection.add({
      "userId": userId,
      "productId": productId,
      "title": title,
      "imageUrl": imageUrl,
      "price": price,
      "isCheckout": false,
      "createdAt": FieldValue.serverTimestamp(),
    });

    return "Berhasil menambahkan produk ke keranjang";
  }

  /// Ambil produk dari keranjang user
  Stream<List<ProductModel>> getCartProducts(String userId) {
    return _cartCollection.where("userId", isEqualTo: userId).snapshots().map((
      snapshot,
    ) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return ProductModel.fromMap(data, id: data['productId']);
      }).toList();
    });
  }

  /// Ambil produk yang masih available (belum checkout)
  Stream<List<ProductModel>> getAvailableProducts() {
    return _productCollection
        .where("isCheckout", isEqualTo: false)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data() as Map<String, dynamic>;
            return ProductModel.fromMap(data, id: doc.id);
          }).toList(),
        );
  }

  //pusing bzir
  //CO
  Future<void> checkoutFromCart(String userId, String productId) async {
    //update produk utama
    await _productCollection.doc(productId).update({"isCheckout": true});

    //update cart use
    final cartSnapshot = await _cartCollection
        .where("userId", isEqualTo: userId)
        .where("productId", isEqualTo: productId)
        .get();

    for (var doc in cartSnapshot.docs) {
      await doc.reference.update({"isCheckout": true});
    }
  }

  Future<void> checkoutProduct({
    required String userId,
    required String productId,
    required String title,
    required String imageUrl,
    required String price,
  }) async {
    //update produk (tandai sudah dibeli)
    await _productCollection.doc(productId).update({"isCheckout": true});

    //hpus dari keranjang user
    final cartSnapshot = await _cartCollection
        .where("userId", isEqualTo: userId)
        .where("productId", isEqualTo: productId)
        .get();

    for (var doc in cartSnapshot.docs) {
      await doc.reference.delete();
    }
    //simpan ke orders (opsional)
    await FirebaseFirestore.instance.collection("orders").add({
      "userId": userId,
      "productId": productId,
      "title": title,
      "imageUrl": imageUrl,
      "price": price,
      "createdAt": FieldValue.serverTimestamp(),
      "status": "pending",
    });
  }
}
