import 'package:flutter/material.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/bin_status_dashboard/bin_status_dashboard.dart';
import '../presentation/alerts_screen/alerts_screen.dart';
import '../presentation/incentives_screen/incentives_screen.dart';
import '../presentation/insights_screen/insights_screen.dart';
import '../presentation/queries_screen/queries_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String alerts = '/alerts';
  static const String incentives = '/incentives';
  static const String insights = '/insights';
  static const String queries = '/queries';

  static Map<String, WidgetBuilder> get routes => {
        login: (context) => const LoginScreen(),
        dashboard: (context) => const BinStatusDashboard(),
        alerts: (context) => const AlertsScreen(),
        incentives: (context) => const IncentivesScreen(),
        insights: (context) => const InsightsScreen(),
        queries: (context) => const QueriesScreen(),
      };
}
