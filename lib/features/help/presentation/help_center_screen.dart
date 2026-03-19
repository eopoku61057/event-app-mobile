import 'package:flutter/material.dart';
import 'package:afrocode_events/core/theme/app_colors.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help Center'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Search help articles...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 24),
          Text('Browse by topic', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          _HelpTopic(icon: Icons.shopping_bag_outlined, title: 'Buy & Register', count: 8),
          _HelpTopic(icon: Icons.confirmation_number_outlined, title: 'Your Tickets', count: 6),
          _HelpTopic(icon: Icons.person_outline, title: 'Your Account', count: 5),
          _HelpTopic(icon: Icons.payment_outlined, title: 'Payments', count: 7),
          _HelpTopic(icon: Icons.event_outlined, title: 'Events', count: 4),
          _HelpTopic(icon: Icons.gavel_outlined, title: 'Terms & Policies', count: 3),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Icon(Icons.support_agent, size: 48, color: AppColors.primary),
                  const SizedBox(height: 12),
                  Text('Still need help?', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  const Text('Contact our support team'),
                  const SizedBox(height: 12),
                  FilledButton(onPressed: () {}, child: const Text('Contact Support')),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HelpTopic extends StatelessWidget {
  final IconData icon;
  final String title;
  final int count;

  const _HelpTopic({required this.icon, required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('$count articles', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right, size: 20),
          ],
        ),
        onTap: () {},
      ),
    );
  }
}
