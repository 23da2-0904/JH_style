import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_constants.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms of Service', style: AppTextStyles.heading3),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textDark, size: 18),
          onPressed: () => context.pop(),
        ),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('1. Acceptance of Terms', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: AppSpacing.sm),
            Text('By accessing and using JH_Style, you agree to be bound by these terms of service.'),
            SizedBox(height: AppSpacing.lg),
            Text('2. User Accounts', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: AppSpacing.sm),
            Text('You are responsible for maintaining the confidentiality of your account credentials and for any activity that occurs under your account.'),
            SizedBox(height: AppSpacing.lg),
            Text('3. Purchases and Payments', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: AppSpacing.sm),
            Text('All purchases through the app are subject to product availability and payment verification.'),
            SizedBox(height: AppSpacing.lg),
            Text('4. Privacy', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(height: AppSpacing.sm),
            Text('Your privacy is important to us. Please review our Privacy Policy to understand how we collect and use your data.'),
          ],
        ),
      ),
    );
  }
}
