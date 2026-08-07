import 'package:flutter/material.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import 'widgets/alert_card_widget.dart';
import 'widgets/alert_settings_widget.dart';
import 'widgets/empty_state_widget.dart';
import '../../routes/app_routes.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  final List<Map<String, dynamic>> _alerts = [
    {
      'title': 'Main St. Bin Full',
      'body': 'Plastic bin is currently at 95% capacity.',
      'priority': 'High',
      'date': 'Just Now'
    },
    {
      'title': 'Scheduled Pickup Delay',
      'body': 'Pickup truck for Route B is delayed by 30 mins.',
      'priority': 'Medium',
      'date': '2 hours ago'
    },
    {
      'title': 'New Goal Unlocked',
      'body': 'You have reached 500 XP this week!',
      'priority': 'Low',
      'date': 'Yesterday'
    },
  ];

  void _showSettings() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => const AlertSettingsWidget(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Alerts',
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: _showSettings,
            tooltip: 'Alert Settings',
          ),
        ],
      ),
      body: _alerts.isEmpty
          ? const Center(child: EmptyStateWidget())
          : ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              itemCount: _alerts.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final alert = _alerts[index];
                return AlertCardWidget(
                  title: alert['title'],
                  body: alert['body'],
                  priority: alert['priority'],
                  date: alert['date'],
                  onDismissed: () {
                    setState(() {
                      _alerts.removeAt(index);
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Alert dismissed'),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    );
                  },
                );
              },
            ),
      bottomNavigationBar: const CustomBottomBar(currentRoute: AppRoutes.alerts),
    );
  }
}
