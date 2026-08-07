import 'package:flutter/material.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import 'widgets/bin_visualization_widget.dart';
import 'widgets/critical_alert_banner_widget.dart';
import 'widgets/quick_actions_grid_widget.dart';
import 'widgets/recent_activity_widget.dart';
import 'widgets/status_card_widget.dart';
import '../../routes/app_routes.dart';

class BinStatusDashboard extends StatelessWidget {
  const BinStatusDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Dashboard',
        showBackButton: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const CriticalAlertBannerWidget(
              message: 'Main St. Plastic Bin is 92% full. Pickup required soon.',
            ),
            const SizedBox(height: 16),
            const StatusCardWidget(),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Bin Capacity',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 16),
            const BinVisualizationWidget(),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Quick Actions',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 16),
            const QuickActionsGridWidget(),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Recent Activity',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 16),
            const RecentActivityWidget(),
            const SizedBox(height: 32),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomBar(currentRoute: AppRoutes.dashboard),
    );
  }
}
