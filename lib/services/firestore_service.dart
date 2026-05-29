import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Stream of all products from Firestore
  Stream<List<ProductModel>> getProducts() {
    return _firestore.collection('products').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => ProductModel.fromMap(doc.data())).toList();
    });
  }

  // Real-time Stream of Cart Items
  Stream<List<Map<String, dynamic>>> getCart(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('cart')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  // Add Item to Firestore Cart
  Future<void> addToCart(String userId, Map<String, dynamic> item) async {
    final docRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('cart')
        .doc(item['productId'].toString());
    
    final doc = await docRef.get();
    if (doc.exists) {
      final currentQty = (doc.data()?['quantity'] ?? 1) as int;
      await docRef.update({'quantity': currentQty + 1});
    } else {
      await docRef.set(item);
    }
  }

  // Update Cart Quantity
  Future<void> updateCartQty(String userId, String itemId, int newQty) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('cart')
        .doc(itemId)
        .update({'quantity': newQty});
  }

  // Remove Item from Cart
  Future<void> removeFromCart(String userId, String itemId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('cart')
        .doc(itemId)
        .delete();
  }

  // Clear Cart
  Future<void> clearCart(String userId) async {
    final cartSnapshot = await _firestore
        .collection('users')
        .doc(userId)
        .collection('cart')
        .get();
    for (final doc in cartSnapshot.docs) {
      await doc.reference.delete();
    }
  }

  // Place Order and Clear Cart atomically
  Future<void> placeOrder(String userId, Map<String, dynamic> orderDetails) async {
    final cartSnapshot = await _firestore
        .collection('users')
        .doc(userId)
        .collection('cart')
        .get();
    
    final cartItems = cartSnapshot.docs.map((doc) => doc.data()).toList();
    double totalPrice = 0;
    for (final item in cartItems) {
      final price = (item['product']?['price'] ?? 0).toDouble();
      final qty = (item['quantity'] ?? 1) as int;
      totalPrice += price * qty;
    }

    final orderId = _firestore
        .collection('users')
        .doc(userId)
        .collection('orders')
        .doc()
        .id;

    final orderData = {
      'id': orderId,
      'items': cartItems,
      'totalPrice': totalPrice,
      ...orderDetails,
    };

    // Save order
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('orders')
        .doc(orderId)
        .set(orderData);

    // Delete cart documents
    for (final doc in cartSnapshot.docs) {
      await doc.reference.delete();
    }
  }

  // Real-time Stream of User Orders
  Stream<List<Map<String, dynamic>>> getOrders(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('orders')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  // Real-time Stream of User Profile Data
  Stream<DocumentSnapshot> getUserData(String userId) {
    return _firestore.collection('users').doc(userId).snapshots();
  }

  // Toggle Favorite
  Future<void> toggleFavorite(String userId, ProductModel product) async {
    final docRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(product.id.toString());
    
    final doc = await docRef.get();
    if (doc.exists) {
      await docRef.delete();
    } else {
      await docRef.set(product.toMap());
    }
  }

  // Stream Favorites
  Stream<List<ProductModel>> getFavorites(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => ProductModel.fromMap(doc.data())).toList());
  }

  // Check if Favorite
  Stream<bool> isFavorite(String userId, String productId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(productId)
        .snapshots()
        .map((snapshot) => snapshot.exists);
  }
}
