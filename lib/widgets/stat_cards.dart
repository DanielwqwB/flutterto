import 'package:flutter/material.dart';
import '../theme.dart';

class StatCards extends StatelessWidget {
  const StatCards({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      _Stat(
        label: 'Employability Score',
        value: '72%',
        change: '↑ 8pts since last semester',
        changeType: 'up',
        valueColor: AppColors.green,
      ),
      _Stat(
        label: 'Skills Tracked',
        value: '34',
        change: 'of 58 in-demand skills',
        changeType: 'neutral',
        valueColor: AppColors.textPrimary,
      ),
      _Stat(
        label: 'Critical Gaps',
        value: '7',
        change: '↑ 2 new gap areas identified',
        changeType: 'down',
        valueColor: AppColors.orange,
      ),
      _Stat(
        label: 'Job Role Matches',
        value: '12',
        change: '↑ 4 roles from last month',
        changeType: 'up',
        valueColor: AppColors.purple,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.4,
      ),
      itemCount: stats.length,
      itemBuilder: (_, i) => _StatCard(stat: stats[i]),
    );
  }
}

class _Stat {
  final String label, value, change, changeType;
  final Color valueColor;
  const _Stat({
    required this.label,
    required this.value,
    required this.change,
    required this.changeType,
    required this.valueColor,
  });
}

class _StatCard extends StatelessWidget {
  final _Stat stat;
  const _StatCard({required this.stat});

  Color get _changeColor {
    if (stat.changeType == 'up') return AppColors.green;
    if (stat.changeType == 'down') return AppColors.orange;
    return AppColors.textMuted;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            stat.label.toUpperCase(),
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 9,
              letterSpacing: 0.8,
            ),
          ),
          Text(
            stat.value,
            style: TextStyle(
              color: stat.valueColor,
              fontSize: 26,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            stat.change,
            style: TextStyle(color: _changeColor, fontSize: 10),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
