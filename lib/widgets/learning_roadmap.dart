import 'package:flutter/material.dart';
import '../theme.dart';
import 'card_header.dart';

class LearningRoadmap extends StatelessWidget {
  const LearningRoadmap({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _RoadmapItem(
        title: 'Python Fundamentals',
        desc: 'Core syntax, data structures, OOP principles',
        status: 'done',
        tags: ['Completed', 'CS 102'],
      ),
      _RoadmapItem(
        title: 'Data Structures & Algorithms',
        desc: 'Trees, graphs, sorting, time complexity',
        status: 'done',
        tags: ['Completed', 'CS 201'],
      ),
      _RoadmapItem(
        title: 'Introduction to Cloud (AWS)',
        desc: 'EC2, S3, IAM, Lambda basics · AWS Academy free tier',
        status: 'active',
        tags: ['In Progress', 'Week 4 / 8', 'AWS Academy'],
        note: 'Estimated completion: Apr 28',
      ),
      _RoadmapItem(
        title: 'Docker & Container Basics',
        desc: 'Images, volumes, compose, orchestration intro',
        status: 'pending',
        tags: ['Pending', 'Coursera'],
        note: 'Unlocks after Cloud module',
      ),
      _RoadmapItem(
        title: 'Kubernetes Orchestration',
        desc: 'Pods, deployments, services, Helm charts',
        status: 'pending',
        tags: ['Pending', 'KodeKloud'],
      ),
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
            title: 'Learning Roadmap',
            subtitle: 'Optimized path based on gap profile',
            actionLabel: 'All',
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Timeline line
                  Column(
                    children: [
                      const SizedBox(height: 6),
                      Expanded(
                        child: Container(
                          width: 1,
                          color: AppColors.border2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      children: List.generate(items.length, (i) {
                        return _RoadmapRow(item: items[i], isLast: i == items.length - 1);
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoadmapItem {
  final String title, desc, status;
  final List<String> tags;
  final String? note;

  const _RoadmapItem({
    required this.title,
    required this.desc,
    required this.status,
    required this.tags,
    this.note,
  });
}

class _RoadmapRow extends StatelessWidget {
  final _RoadmapItem item;
  final bool isLast;

  const _RoadmapRow({required this.item, required this.isLast});

  Widget _buildDot() {
    if (item.status == 'done') {
      return Container(
        width: 14,
        height: 14,
        decoration: const BoxDecoration(color: AppColors.green, shape: BoxShape.circle),
        child: const Center(
          child: CircleAvatar(radius: 2, backgroundColor: Colors.white),
        ),
      );
    }
    if (item.status == 'active') {
      return Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.purple, width: 2),
          color: AppColors.surface,
        ),
      );
    }
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.textMuted, width: 2),
        color: AppColors.surface,
      ),
    );
  }

  Color get _titleColor {
    if (item.status == 'active') return AppColors.purple;
    if (item.status == 'pending') return AppColors.textSecondary;
    return AppColors.textPrimary;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Transform.translate(
            offset: const Offset(-23, 0),
            child: _buildDot(),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    color: _titleColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.desc,
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: List.generate(item.tags.length, (i) {
                    final isStatusTag = i == 0 && item.status == 'active';
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: isStatusTag ? Colors.transparent : AppColors.surface3,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: isStatusTag ? AppColors.purple : AppColors.border,
                        ),
                      ),
                      child: Text(
                        item.tags[i],
                        style: TextStyle(
                          color: isStatusTag ? AppColors.purple : AppColors.textSecondary,
                          fontSize: 10,
                        ),
                      ),
                    );
                  }),
                ),
                if (item.note != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    item.note!,
                    style: const TextStyle(color: AppColors.textMuted, fontSize: 10),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
