import 'package:flutter/material.dart';
import '../../widgets/custom_bottom_bar.dart';
import 'widgets/achievement_badges_section.dart';
import 'widgets/leaderboard_tab.dart';
import 'widgets/recent_activity_feed.dart';
import 'widgets/reward_points_card.dart';
import 'widgets/weekly_challenges_section.dart';
import 'widgets/redeem_rewards_modal.dart';
import '../../routes/app_routes.dart';

class IncentivesScreen extends StatefulWidget {
  const IncentivesScreen({super.key});

  @override
  State<IncentivesScreen> createState() => _IncentivesScreenState();
}

class _IncentivesScreenState extends State<IncentivesScreen> with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  void _showRedeemModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const RedeemRewardsModal(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Rewards & Leaderboard', 
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelStyle: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          unselectedLabelStyle: Theme.of(context).textTheme.bodyMedium,
          indicatorSize: TabBarIndicatorSize.tab,
          indicatorWeight: 3,
          tabs: const [
            Tab(text: 'Earn Rewards'),
            Tab(text: 'Leaderboard'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 16),
                RewardPointsCard(onRedeemPressed: _showRedeemModal),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text('Weekly Challenges', style: Theme.of(context).textTheme.titleLarge),
                ),
                const SizedBox(height: 16),
                const WeeklyChallengesSection(),
                const SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text('Achievement Badges', style: Theme.of(context).textTheme.titleLarge),
                ),
                const SizedBox(height: 16),
                const AchievementBadgesSection(),
                const SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text('Points Activity Log', style: Theme.of(context).textTheme.titleLarge),
                ),
                const SizedBox(height: 16),
                const RecentActivityFeed(),
                const SizedBox(height: 32),
              ],
            ),
          ),
          const LeaderboardTab(),
        ],
      ),
      bottomNavigationBar: const CustomBottomBar(currentRoute: AppRoutes.incentives),
    );
  }
}
