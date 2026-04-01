import 'package:flutter/material.dart';
import '../theme.dart';
import 'card_header.dart';

class JobMatches extends StatelessWidget {
  const JobMatches({super.key});

  @override
  Widget build(BuildContext context) {
    final jobs = [
      _Job(
        initials: 'Ac',
        title: 'Junior Backend Developer',
        company: 'Accenture Philippines · Makati',
        tags: ['Python', 'REST APIs', 'SQL'],
        match: 84,
        color: AppColors.green,
      ),
      _Job(
        initials: 'Sy',
        title: 'Software Engineer Trainee',
        company: 'Symph · Cebu (Remote OK)',
        tags: ['React', 'Node.js', 'Git'],
        match: 79,
        color: AppColors.purple,
      ),
      _Job(
        initials: 'ID',
        title: 'Data Analyst — Entry Level',
        company: 'IdeaSpace PH · Manila',
        tags: ['SQL', 'Python', 'Tableau'],
        match: 71,
        color: AppColors.blue,
      ),
      _Job(
        initials: 'QA',
        title: 'QA Engineer',
        company: 'KodeCo · Pasig',
        tags: ['Selenium', 'JIRA'],
        match: 64,
        color: AppColors.orange,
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
            title: 'Job Role Matches',
            subtitle: 'Cosine similarity · live postings',
            actionLabel: 'All',
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: jobs
                  .map((j) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _JobCard(job: j),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Job {
  final String initials, title, company;
  final List<String> tags;
  final int match;
  final Color color;

  const _Job({
    required this.initials,
    required this.title,
    required this.company,
    required this.tags,
    required this.match,
    required this.color,
  });
}

class _JobCard extends StatelessWidget {
  final _Job job;
  const _JobCard({required this.job});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: job.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: job.color.withOpacity(0.25)),
            ),
            child: Center(
              child: Text(
                job.initials,
                style: TextStyle(
                  color: job.color,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  job.title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  job.company,
                  style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 4,
                  children: job.tags
                      .map((tag) => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.surface3,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Text(
                              tag,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 9,
                              ),
                            ),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${job.match}%',
                style: TextStyle(
                  color: job.color,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'match',
                style: TextStyle(color: AppColors.textMuted, fontSize: 9),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
