import 'package:flutter/material.dart';
import 'package:afrocode_events/core/theme/app_colors.dart';

class MyTicketsScreen extends StatelessWidget {
  const MyTicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Tickets'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Upcoming'),
              Tab(text: 'Past'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildEmptyState(context, 'No upcoming tickets', 'Browse events to get your first ticket!'),
            _buildEmptyState(context, 'No past tickets', 'Your past event tickets will appear here.'),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, String title, String subtitle) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.confirmation_number_outlined, size: 80, color: AppColors.grey.withValues(alpha: 0.5)),
          const SizedBox(height: 16),
          Text(title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(subtitle, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.grey)),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () {},
            child: const Text('Browse Events'),
          ),
        ],
      ),
    );
  }
}
