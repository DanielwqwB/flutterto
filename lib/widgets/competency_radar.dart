import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme.dart';
import 'card_header.dart';

class CompetencyRadar extends StatelessWidget {
  const CompetencyRadar({super.key});

  @override
  Widget build(BuildContext context) {
    final labels = ['Backend', 'Frontend', 'DevOps', 'Cloud', 'ML/AI', 'Database'];
    final myValues = [82.0, 61.0, 24.0, 22.0, 17.0, 74.0];
    final industryValues = [78.0, 85.0, 72.0, 88.0, 65.0, 70.0];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          CardHeader(
            title: 'Competency Profile',
            subtitle: 'Your skills vs. industry benchmark',
            actionLabel: 'View',
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              height: 260,
              child: RadarChart(
                RadarChartData(
                  dataSets: [
                    RadarDataSet(
                      dataEntries: myValues.map((v) => RadarEntry(value: v)).toList(),
                      fillColor: AppColors.green.withOpacity(0.3),
                      borderColor: AppColors.green,
                      borderWidth: 2,
                    ),
                    RadarDataSet(
                      dataEntries: industryValues.map((v) => RadarEntry(value: v)).toList(),
                      fillColor: AppColors.purple.withOpacity(0.15),
                      borderColor: AppColors.purple,
                      borderWidth: 1.5,
                    ),
                  ],
                  radarShape: RadarShape.polygon,
                  tickCount: 4,
                  ticksTextStyle: const TextStyle(fontSize: 0, color: Colors.transparent),
                  tickBorderData: const BorderSide(color: Color(0x14FFFFFF), width: 1),
                  gridBorderData: const BorderSide(color: Color(0x14FFFFFF), width: 1),
                  radarBorderData: const BorderSide(color: Color(0x14FFFFFF)),
                  getTitle: (index, angle) => RadarChartTitle(
                    text: labels[index],
                    angle: angle,
                  ),
                  titleTextStyle: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                  ),
                  titlePositionPercentageOffset: 0.15,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _Legend(color: AppColors.green, label: 'My skills'),
                const SizedBox(width: 20),
                _Legend(color: AppColors.purple, label: 'Industry benchmark'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;
  const _Legend({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color.withOpacity(0.7), shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
      ],
    );
  }
}
