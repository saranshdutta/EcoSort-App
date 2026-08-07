import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class CustomBottomBar extends StatelessWidget {
  final String currentRoute;

  const CustomBottomBar({super.key, required this.currentRoute});

  void _onItemTapped(BuildContext context, int index) {
    String route = AppRoutes.dashboard;
    switch (index) {
      case 0:
        route = AppRoutes.dashboard;
        break;
      case 1:
        route = AppRoutes.alerts;
        break;
      case 2:
        route = AppRoutes.incentives;
        break;
      case 3:
        route = AppRoutes.insights;
        break;
      case 4:
        route = AppRoutes.queries;
        break;
    }
    if (currentRoute == route) return;
    Navigator.pushReplacementNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: _getSelectedIndex(),
      onDestinationSelected: (index) => _onItemTapped(context, index),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.dashboard_outlined),
          selectedIcon: Icon(Icons.dashboard_rounded),
          label: 'Dashboard',
        ),
        NavigationDestination(
          icon: Icon(Icons.notifications_none_rounded),
          selectedIcon: Icon(Icons.notifications_active_rounded),
          label: 'Alerts',
        ),
        NavigationDestination(
          icon: Icon(Icons.emoji_events_outlined),
          selectedIcon: Icon(Icons.emoji_events_rounded),
          label: 'Incentives',
        ),
        NavigationDestination(
          icon: Icon(Icons.analytics_outlined),
          selectedIcon: Icon(Icons.analytics_rounded),
          label: 'Insights',
        ),
        NavigationDestination(
          icon: Icon(Icons.support_agent_outlined),
          selectedIcon: Icon(Icons.support_agent_rounded),
          label: 'Queries',
        ),
      ],
    );
  }

  int _getSelectedIndex() {
    switch (currentRoute) {
      case AppRoutes.dashboard:
        return 0;
      case AppRoutes.alerts:
        return 1;
      case AppRoutes.incentives:
        return 2;
      case AppRoutes.insights:
        return 3;
      case AppRoutes.queries:
        return 4;
      default:
        return 0;
    }
  }
}
