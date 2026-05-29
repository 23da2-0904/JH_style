import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../constants/app_constants.dart';
import '../models/product_model.dart';
import '../services/firestore_service.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('Favorites', style: AppTextStyles.heading2),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textDark, size: 18),
            onPressed: () => context.canPop() ? context.pop() : context.go('/home'),
          ),
        ),
        body: const Center(child: Text('Please log in to see your favorites.')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Favorites', style: AppTextStyles.heading2),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textDark, size: 18),
          onPressed: () => context.canPop() ? context.pop() : context.go('/home'),
        ),
      ),
      body: StreamBuilder<List<ProductModel>>(
        stream: FirestoreService().getFavorites(user.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final favorites = snapshot.data ?? [];

          if (favorites.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_outline,
                      size: 80, color: AppColors.accent.withAlpha(99)),
                  const SizedBox(height: AppSpacing.md),
                  const Text('Your wishlist is empty', style: AppTextStyles.heading3),
                  const SizedBox(height: AppSpacing.sm),
                  const Text('Tap the heart icon on products to save them here.', style: AppTextStyles.bodyGrey),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final product = favorites[index];
              return Card(
                margin: const EdgeInsets.only(bottom: AppSpacing.md),
                color: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  side: const BorderSide(color: AppColors.border),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(AppSpacing.sm),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    child: _buildImage(product.images.isNotEmpty ? product.images[0] : ''),
                  ),
                  title: Text(product.name, style: AppTextStyles.body),
                  subtitle: Text('Rs. ${product.price.toStringAsFixed(2)}', style: AppTextStyles.price.copyWith(fontSize: 14)),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline, color: AppColors.accent),
                    onPressed: () {
                      FirestoreService().toggleFavorite(user.uid, product);
                    },
                  ),
                  onTap: () {
                    context.push('/product/${product.id}', extra: product);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildImage(String path) {
    if (path.isEmpty) return const SizedBox(width: 50, height: 50);
    final isAsset = path.startsWith('assets/');
    if (isAsset) {
      return Image.asset(path, width: 50, height: 50, fit: BoxFit.cover);
    }
    return Image.network(path, width: 50, height: 50, fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, size: 30));
  }
}
