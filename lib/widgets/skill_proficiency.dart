import 'package:flutter/material.dart';
import '../theme.dart';
import 'card_header.dart';

class SkillProficiency extends StatelessWidget {
  const SkillProficiency({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = [
      _Skill('Python Programming', 82, AppColors.green),
      _Skill('SQL & Databases', 74, AppColors.green),
      _Skill('Web Development (React)', 61, AppColors.purple),
      _Skill('Linux / CLI', 55, AppColors.purple),
      _Skill('Networking Fundamentals', 48, AppColors.yellow),
      _Skill('Cloud Computing', 22, AppColors.orange),
      _Skill('Machine Learning', 17, AppColors.orange),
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
            title: 'Skill Proficiency Tracker',
            subtitle: 'Assessment-based · updated Apr 2025',
            actionLabel: 'Quiz',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: List.generate(skills.length, (i) {
                final isLast = i == skills.length - 1;
                return _SkillRow(skill: skills[i], isLast: isLast);
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _Skill {
  final String name;
  final int percent;
  final Color color;
  const _Skill(this.name, this.percent, this.color);
}

class _SkillRow extends StatelessWidget {
  final _Skill skill;
  final bool isLast;

  const _SkillRow({required this.skill, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: isLast ? null : const Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                skill.name,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '${skill.percent}%',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: skill.percent / 100,
              minHeight: 6,
              backgroundColor: AppColors.surface3,
              valueColor: AlwaysStoppedAnimation<Color>(skill.color),
            ),
          ),
        ],
      ),
    );
  }
}
