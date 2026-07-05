import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Placeholder screen for account/settings — theme toggle, storage usage,
/// playback quality preferences, etc.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Profile coming soon', style: TextStyle(color: AppColors.dim)),
    );
  }
}
