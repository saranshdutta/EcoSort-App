import 'package:flutter/material.dart';

class CommunityInsightsWidget extends StatelessWidget {
  const CommunityInsightsWidget({super.key});

  Widget _buildRankingCard(BuildContext context, int rank, String neighborhood, String amount, bool isUp) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: rank == 1 ? Colors.amber.withValues(alpha: 0.2) : Colors.grey.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '#$rank',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: rank == 1 ? Colors.orange[800] : Colors.grey[700],
              ),
            ),
          ),
        ),
        title: Text(neighborhood, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Row(
            children: [
              Icon(
                isUp ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                size: 14,
                color: isUp ? Colors.green : Colors.red,
              ),
              const SizedBox(width: 4),
              Text(
                isUp ? 'Trending up' : 'Trending down',
                style: TextStyle(color: isUp ? Colors.green : Colors.red, fontSize: 12),
              ),
            ],
          ),
        ),
        trailing: Text(
          amount,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: Theme.of(context).colorScheme.primary,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const Text(
                    'Your Neighborhood Rank',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '#4',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Top 15% in the city this month',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text('Top Neighborhoods', style: Theme.of(context).textTheme.titleLarge),
          ),
          const SizedBox(height: 16),
          _buildRankingCard(context, 1, 'Green Valley', '2,450 kg', true),
          _buildRankingCard(context, 2, 'Pine Ridge', '2,100 kg', true),
          _buildRankingCard(context, 3, 'Sunny Side', '1,980 kg', false),
          _buildRankingCard(context, 4, 'Your Area', '1,750 kg', true),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
