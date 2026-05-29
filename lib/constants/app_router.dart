import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';
import 'app_constants.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/home_screen.dart';
import '../screens/product_listing_screen.dart';
import '../screens/product_detail_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/checkout_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/main_shell.dart';
import '../screens/orders_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/change_password_screen.dart';
import '../screens/language_screen.dart';
import '../screens/help_screen.dart';
import '../screens/terms_screen.dart';
import '../models/product_model.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
          (dynamic _) => notifyListeners(),
        );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    refreshListenable: GoRouterRefreshStream(FirebaseAuth.instance.authStateChanges()),
    redirect: (context, state) {
      final loggedIn = FirebaseAuth.instance.currentUser != null;
      final isSplash = state.matchedLocation == '/splash';
      if (isSplash) return null;

      final isAuthRoute =
          state.matchedLocation == '/login' || state.matchedLocation == '/register';

      if (!loggedIn && !isAuthRoute) {
        return '/login';
      }
      if (loggedIn && isAuthRoute) {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(
          path: '/splash', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterScreen()),

      // Main shell with bottom nav
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
              path: '/home', builder: (context, state) => const HomeScreen()),
          GoRoute(
              path: '/cart', builder: (context, state) => const CartScreen()),
          GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen()),
          GoRoute(
            path: '/products',
            builder: (context, state) {
              final category = state.uri.queryParameters['category'] ?? 'All';
              return ProductListingScreen(category: category);
            },
          ),
          GoRoute(
            path: '/product/:id',
            builder: (context, state) {
              final extraProduct = state.extra;
              if (extraProduct is ProductModel) {
                return ProductDetailScreen(product: extraProduct);
              }

              final productId = state.pathParameters['id'];
              if (productId != null) {
                final product =
                    AppDummyData.products.map(ProductModel.fromMap).firstWhere(
                          (item) => item.id == productId,
                          orElse: () => const ProductModel(
                            id: 'unknown',
                            name: 'Product not found',
                            brand: '',
                            price: 0,
                            oldPrice: 0,
                            rating: 0,
                            reviews: 0,
                            category: '',
                            image: '',
                            images: [''],
                            sizes: [],
                            colors: [],
                            description:
                                'The requested product could not be found.',
                            isFeatured: false,
                          ),
                        );

                return ProductDetailScreen(product: product);
              }

              return const Scaffold(
                body: Center(child: Text('Product not found')),
              );
            },
          ),
        ],
      ),

      GoRoute(
          path: '/checkout',
          builder: (context, state) => const CheckoutScreen()),
      GoRoute(
          path: '/orders',
          builder: (context, state) => const OrdersScreen()),
      GoRoute(
          path: '/favorites',
          builder: (context, state) => const FavoritesScreen()),
      GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen()),
      GoRoute(
        path: '/change-password',
        builder: (context, state) => const ChangePasswordScreen(),
      ),
      GoRoute(
        path: '/language',
        builder: (context, state) => const LanguageScreen(),
      ),
      GoRoute(
        path: '/help',
        builder: (context, state) => const HelpScreen(),
      ),
      GoRoute(
        path: '/terms',
        builder: (context, state) => const TermsScreen(),
      ),
    ],
  );
}
