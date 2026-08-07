import 'package:flutter/material.dart';

class AchievementBadgesSection extends StatelessWidget {
  const AchievementBadgesSection({super.key});

  Widget _buildBadge(BuildContext context, String label, IconData icon, Color color, bool unlocked) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: unlocked ? color.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.1),
            shape: BoxShape.circle,
            border: unlocked ? Border.all(color: color, width: 2) : null,
          ),
          child: Icon(
            icon,
            size: 36,
            color: unlocked ? color : Colors.grey.withValues(alpha: 0.5),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: unlocked ? null : Colors.grey,
              ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 16,
        runSpacing: 24,
        children: [
          _buildBadge(context, 'First Recycle', Icons.eco_rounded, Colors.green, true),
          _buildBadge(context, 'Top 10%', Icons.emoji_events_rounded, Colors.orange, true),
          _buildBadge(context, '100kg Saved', Icons.fitness_center_rounded, Colors.blue, false),
          _buildBadge(context, 'Streak 7', Icons.local_fire_department_rounded, Colors.red, false),
        ],
      ),
    );
  }
}
