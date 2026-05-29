import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_constants.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & FAQ', style: AppTextStyles.heading3),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.surface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textDark, size: 18),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: const [
          ExpansionTile(
            title: Text('How do I track my order?'),
            children: [
              Padding(
                padding: EdgeInsets.all(AppSpacing.sm),
                child: Text('You can track your order in the Orders section of the app. A tracking number will be provided once your order ships.'),
              ),
            ],
          ),
          ExpansionTile(
            title: Text('What is your return policy?'),
            children: [
              Padding(
                padding: EdgeInsets.all(AppSpacing.sm),
                child: Text('We offer a 30-day return policy for unused items in their original packaging. Please contact support for a return label.'),
              ),
            ],
          ),
          ExpansionTile(
            title: Text('How can I contact customer support?'),
            children: [
              Padding(
                padding: EdgeInsets.all(AppSpacing.sm),
                child: Text('You can reach us at support@jhstyle.com or call us at 1-800-JHSTYLE during normal business hours.'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
