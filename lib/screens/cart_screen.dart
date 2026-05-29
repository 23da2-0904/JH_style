import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../constants/app_constants.dart';
import '../models/product_model.dart';
import '../services/firestore_service.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) {
      return const Scaffold(
        body: Center(child: Text('Please log in to view your cart')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Shopping Cart', style: AppTextStyles.heading2),
        elevation: 0,
      ),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: FirestoreService().getCart(userId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: AppColors.accent));
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error loading cart: ${snapshot.error}'));
          }

          final cartItems = snapshot.data ?? [];
          if (cartItems.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_bag_outlined,
                      size: 80, color: AppColors.textGrey.withAlpha(77)),
                  const SizedBox(height: AppSpacing.md),
                  const Text('Your cart is empty',
                      style: AppTextStyles.heading3),
                  const SizedBox(height: AppSpacing.md),
                  ElevatedButton(
                    onPressed: () => GoRouter.of(context).go('/home'),
                    child: const Text('Continue Shopping'),
                  ),
                ],
              ),
            );
          }

          double totalPrice = 0;
          for (final item in cartItems) {
            final price = (item['product']?['price'] ?? 0).toDouble();
            final qty = (item['quantity'] ?? 1) as int;
            totalPrice += price * qty;
          }

          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  itemCount: cartItems.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (_, i) {
                    final item = cartItems[i];
                    final productMap = item['product'] as Map<String, dynamic>? ?? {};
                    final product = ProductModel.fromMap(productMap);
                    final String itemId = item['productId'].toString();
                    final int quantity = (item['quantity'] ?? 1) as int;

                    return Row(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(AppRadius.md),
                            image: DecorationImage(
                              image: NetworkImage(product.image),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(product.name,
                                  style: AppTextStyles.heading3),
                              Text('Rs. ${product.price}',
                                  style: AppTextStyles.price),
                              const SizedBox(height: AppSpacing.sm),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove, size: 18),
                                    onPressed: () {
                                      if (quantity > 1) {
                                        FirestoreService().updateCartQty(userId, itemId, quantity - 1);
                                      } else {
                                        FirestoreService().removeFromCart(userId, itemId);
                                      }
                                    },
                                  ),
                                  Text('$quantity'),
                                  IconButton(
                                    icon: const Icon(Icons.add, size: 18),
                                    onPressed: () {
                                      FirestoreService().updateCartQty(userId, itemId, quantity + 1);
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline,
                              color: AppColors.accent),
                          onPressed: () => FirestoreService().removeFromCart(userId, itemId),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total:', style: AppTextStyles.heading3),
                        Text(
                            'Rs. ${totalPrice.toStringAsFixed(2)}',
                            style: AppTextStyles.price),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ElevatedButton(
                      onPressed: () => context.push('/checkout'),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accent),
                      child: const Text('Proceed to Checkout',
                          style: AppTextStyles.button),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
