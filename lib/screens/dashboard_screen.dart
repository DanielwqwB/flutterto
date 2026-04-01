import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/top_bar.dart';
import '../widgets/stat_cards.dart';
import '../widgets/competency_radar.dart';
import '../widgets/skill_gaps.dart';
import '../widgets/learning_roadmap.dart';
import '../widgets/job_matches.dart';
import '../widgets/skill_proficiency.dart';
import '../widgets/curriculum_heatmap.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const TopBar(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: const [
                StatCards(),
                SizedBox(height: 16),
                CompetencyRadar(),
                SizedBox(height: 16),
                SkillGaps(),
                SizedBox(height: 16),
                LearningRoadmap(),
                SizedBox(height: 16),
                JobMatches(),
                SizedBox(height: 16),
                SkillProficiency(),
                SizedBox(height: 16),
                CurriculumHeatmap(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
