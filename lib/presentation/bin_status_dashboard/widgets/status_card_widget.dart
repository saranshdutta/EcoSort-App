import 'package:flutter/material.dart';

class StatusCardWidget extends StatelessWidget {
  const StatusCardWidget({super.key});

  Widget _buildStat(BuildContext context, String value, String label, Color color) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: color),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildStat(context, '350', 'Total Points', Colors.green),
            Container(height: 40, width: 1, color: Colors.grey.withValues(alpha: 0.3)),
            _buildStat(context, '75%', 'Recycle Rate', Colors.blue),
            Container(height: 40, width: 1, color: Colors.grey.withValues(alpha: 0.3)),
            _buildStat(context, '12.5 kg', 'CO₂ Saved', Colors.teal),
          ],
        ),
      ),
    );
  }
}
