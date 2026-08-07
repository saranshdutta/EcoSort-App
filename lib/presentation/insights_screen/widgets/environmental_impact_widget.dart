import 'package:flutter/material.dart';

class EnvironmentalImpactWidget extends StatelessWidget {
  const EnvironmentalImpactWidget({super.key});

  Widget _buildImpactMetric(BuildContext context, String title, String value, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[700])),
                  const SizedBox(height: 4),
                  Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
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
            color: Colors.teal[700],
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const Icon(Icons.public_rounded, color: Colors.white, size: 48),
                  const SizedBox(height: 16),
                  const Text(
                    'Your Lifetime Impact',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Equivalent to planting',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '14 Trees',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text('Metrics', style: Theme.of(context).textTheme.titleLarge),
          ),
          const SizedBox(height: 16),
          _buildImpactMetric(context, 'CO₂ Emissions Saved', '125.5 kg', Icons.cloud_done_rounded, Colors.teal),
          _buildImpactMetric(context, 'Water Preserved', '450 Liters', Icons.water_drop_rounded, Colors.blue),
          _buildImpactMetric(context, 'Landfill Space Saved', '2.4 Cubic Meters', Icons.landscape_rounded, Colors.brown),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
