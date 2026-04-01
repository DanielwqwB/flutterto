import 'package:flutter/material.dart';
import '../theme.dart';
import 'card_header.dart';

class SkillGaps extends StatelessWidget {
  const SkillGaps({super.key});

  @override
  Widget build(BuildContext context) {
    final gaps = [
      _Gap('Kubernetes / Docker', 0.91, 'high'),
      _Gap('AWS / GCP Cloud Platforms', 0.87, 'high'),
      _Gap('TensorFlow / PyTorch', 0.79, 'high'),
      _Gap('CI/CD Pipelines', 0.63, 'mid'),
      _Gap('System Design', 0.55, 'mid'),
      _Gap('TypeScript', 0.28, 'low'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          CardHeader(
            title: 'Top Skill Gaps',
            subtitle: 'NLP-extracted from 1,847 job posts',
            actionLabel: 'Full',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: List.generate(gaps.length, (i) {
                final gap = gaps[i];
                final isLast = i == gaps.length - 1;
                return _GapRow(gap: gap, isLast: isLast, rank: i + 1);
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _Gap {
  final String name;
  final double score;
  final String level;
  const _Gap(this.name, this.score, this.level);

  Color get barColor {
    if (level == 'high') return AppColors.orange;
    if (level == 'mid') return AppColors.yellow;
    return AppColors.green;
  }

  Color get badgeText {
    if (level == 'high') return AppColors.orangeLight;
    if (level == 'mid') return AppColors.yellow;
    return AppColors.greenLight;
  }

  Color get badgeBg {
    if (level == 'high') return AppColors.orange.withOpacity(0.15);
    if (level == 'mid') return const Color(0xFFBA7517).withOpacity(0.15);
    return AppColors.green.withOpacity(0.15);
  }
}

class _GapRow extends StatelessWidget {
  final _Gap gap;
  final bool isLast;
  final int rank;

  const _GapRow({required this.gap, required this.isLast, required this.rank});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: isLast ? null : const Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 20,
            child: Text(
              '$rank',
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gap.name,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: gap.score,
                    minHeight: 4,
                    backgroundColor: AppColors.surface3,
                    valueColor: AlwaysStoppedAnimation<Color>(gap.barColor),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: gap.badgeBg,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              gap.level[0].toUpperCase() + gap.level.substring(1),
              style: TextStyle(color: gap.badgeText, fontSize: 9, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 40,
            child: Text(
              '+${gap.score.toStringAsFixed(2)}',
              textAlign: TextAlign.right,
              style: TextStyle(
                color: gap.barColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
