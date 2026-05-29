import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_constants.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Settings', style: AppTextStyles.heading2),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textDark, size: 18),
          onPressed: () => context.canPop() ? context.pop() : context.go('/home'),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          _buildSectionHeader('Account Settings'),
          _buildSettingTile(Icons.person_outline, 'Edit Profile', 'Update your name, email & address', onTap: () => context.go('/profile')),
          _buildSettingTile(Icons.lock_outline, 'Change Password', 'Keep your account secure', onTap: () => context.push('/change-password')),
          const SizedBox(height: AppSpacing.lg),
          _buildSectionHeader('Preferences'),
          _buildSettingTile(
            Icons.notifications_none, 
            'Notifications', 
            'Control updates and order alerts', 
            trailing: Switch(
              value: _notificationsEnabled, 
              onChanged: (value) {
                setState(() {
                  _notificationsEnabled = value;
                });
              },
            ),
          ),
          _buildSettingTile(Icons.language, 'Language', 'English (US)', onTap: () => context.push('/language')),
          const SizedBox(height: AppSpacing.lg),
          _buildSectionHeader('Support'),
          _buildSettingTile(Icons.help_outline, 'Help & FAQ', 'Find answers to common questions', onTap: () => context.push('/help')),
          _buildSettingTile(Icons.description_outlined, 'Terms of Service', 'Read our terms & policies', onTap: () => context.push('/terms')),
          const SizedBox(height: AppSpacing.xl),
          const Center(
            child: Text('JH_Style Version 1.0.0', style: AppTextStyles.caption),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
      child: Text(
        title.toUpperCase(),
        style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.bold, letterSpacing: 1.1),
      ),
    );
  }

  Widget _buildSettingTile(IconData icon, String title, String subtitle, {Widget? trailing, VoidCallback? onTap}) {
    return Card(
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        side: const BorderSide(color: AppColors.border),
      ),
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title, style: AppTextStyles.body),
        subtitle: subtitle.isNotEmpty ? Text(subtitle, style: AppTextStyles.caption) : null,
        trailing: trailing ?? const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textGrey),
        onTap: trailing == null ? onTap : null,
      ),
    );
  }
}
