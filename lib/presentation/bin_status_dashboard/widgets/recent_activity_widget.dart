import 'package:flutter/material.dart';

class RecentActivityWidget extends StatelessWidget {
  const RecentActivityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      itemCount: 3,
      itemBuilder: (context, index) {
        final List<Map<String, String>> activities = [
          {'title': 'Sorted 1.5kg Organic Waste', 'subtitle': 'Earned 15 points â€¢ 2 hours ago', 'icon': 'green'},
          {'title': 'Plastics Bin Pickup Completed', 'subtitle': 'By Operator John â€¢ 5 hours ago', 'icon': 'blue'},
          {'title': 'Weekly Challenge Completed', 'subtitle': 'Earned bonus 50 points â€¢ Yesterday', 'icon': 'gold'}
        ];
        final act = activities[index];
        final color = act['icon'] == 'green' ? Colors.green : (act['icon'] == 'blue' ? Colors.blue : Colors.orange);
        
        return Card(
          margin: const EdgeInsets.only(bottom: 12.0),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            leading: CircleAvatar(
              radius: 24,
              backgroundColor: color.withValues(alpha: 0.1),
              child: Icon(Icons.eco_rounded, color: color),
            ),
            title: Text(
              act['title']!, 
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Text(
                act['subtitle']!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
              ),
            ),
            trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
          ),
        );
      },
    );
  }
}
