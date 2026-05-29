import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'constants/app_router.dart';
import 'constants/app_constants.dart';
import 'providers/cart_provider.dart';
import 'services/auth_service.dart';
import 'firebase_options.dart';

Future<void> migrateProductsToFirestore() async {
  try {
    final firestore = FirebaseFirestore.instance;
    const products = AppDummyData.products;
    
    for (final product in products) {
      final String id = product['id'].toString();
      await firestore.collection('products').doc(id).set(product);
    }
    // ignore: avoid_print
    print('Upload complete');
  } catch (e) {
    // ignore: avoid_print
    print('Error migrating products: $e');
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Run data migration once before runApp
  await migrateProductsToFirestore();

  // Check auth state in main.dart using AuthService
  final authService = AuthService();
  final user = authService.currentUser;
  if (user != null) {
    // ignore: avoid_print
    print('Firebase Auth State: Logged in as ${user.email}');
    // Proactively save user details to Firestore if not present
    FirebaseFirestore.instance.collection('users').doc(user.uid).get().then((doc) {
      if (!doc.exists) {
        FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'email': user.email,
          'name': user.displayName ?? (user.email != null ? user.email!.split('@').first : 'User'),
          'createdAt': FieldValue.serverTimestamp(),
        }).then((_) {
          // ignore: avoid_print
          print('Proactively saved existing user ${user.email} to Firestore users collection');
        }).catchError((e) {
          // ignore: avoid_print
          print('Error checking/saving user: $e');
        });
      }
    });
  } else {
    // ignore: avoid_print
    print('Firebase Auth State: Logged out');
  }

  // Monitor auth state changes dynamically
  authService.authStateChanges.listen((user) {
    if (user != null) {
      // ignore: avoid_print
      print('Firebase Auth State Change: Logged in as ${user.email}');
      // Proactively ensure logged-in user is saved in Firestore users collection
      FirebaseFirestore.instance.collection('users').doc(user.uid).get().then((doc) {
        if (!doc.exists) {
          FirebaseFirestore.instance.collection('users').doc(user.uid).set({
            'uid': user.uid,
            'email': user.email,
            'name': user.displayName ?? (user.email != null ? user.email!.split('@').first : 'User'),
            'createdAt': FieldValue.serverTimestamp(),
          });
        }
      });
    } else {
      // ignore: avoid_print
      print('Firebase Auth State Change: Logged out');
    }
  });

  runApp(const JHStyleApp());
}

class JHStyleApp extends StatelessWidget {
  const JHStyleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp.router(
        title: 'JH_Style',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.accent, // champagne gold
            primary: AppColors.primary,
          ),
          scaffoldBackgroundColor: AppColors.background,
          fontFamily: 'Roboto',
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.surface,
            elevation: 0,
            centerTitle: true,
            iconTheme: IconThemeData(color: AppColors.textDark),
            titleTextStyle: AppTextStyles.heading3,
          ),
        ),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
