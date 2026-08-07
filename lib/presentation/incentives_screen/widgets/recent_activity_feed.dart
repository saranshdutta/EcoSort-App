import 'package:flutter/material.dart';

class RecentActivityFeed extends StatelessWidget {
  const RecentActivityFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12.0),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
              child: Icon(Icons.add_circle_outline_rounded, color: Theme.of(context).colorScheme.primary),
            ),
            title: Text('Recycled Glass Bottles', style: Theme.of(context).textTheme.titleMedium),
            subtitle: Text('Added +20 XP', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey)),
            trailing: const Text('2h ago', style: TextStyle(color: Colors.grey, fontSize: 12)),
          ),
        );
      },
    );
  }
}
