import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:afrocode_events/core/theme/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () => context.push('/help'),
            icon: const Icon(Icons.help_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: AppColors.primaryLight,
            child: Icon(Icons.person, size: 50, color: AppColors.primary),
          ),
          const SizedBox(height: 12),
          Text(
            'Guest User',
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          Text(
            'Sign in to access all features',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          _ProfileMenuItem(icon: Icons.bookmark_outline, title: 'Saved Events', onTap: () {}),
          _ProfileMenuItem(icon: Icons.people_outline, title: 'Following', onTap: () {}),
          _ProfileMenuItem(icon: Icons.receipt_long, title: 'Order History', onTap: () {}),
          _ProfileMenuItem(icon: Icons.dashboard_outlined, title: 'Organizer Dashboard', onTap: () {}),
          const Divider(height: 32),
          _ProfileMenuItem(icon: Icons.notifications_outlined, title: 'Notifications', onTap: () {}),
          _ProfileMenuItem(icon: Icons.settings_outlined, title: 'Settings', onTap: () {}),
          _ProfileMenuItem(icon: Icons.help_outline, title: 'Help Center', onTap: () => context.push('/help')),
          const Divider(height: 32),
          _ProfileMenuItem(
            icon: Icons.logout,
            title: 'Sign Out',
            onTap: () => context.go('/auth'),
            isDestructive: true,
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;

  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppColors.error : null;
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color)),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
