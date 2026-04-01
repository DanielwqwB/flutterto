import 'package:flutter/material.dart';
import '../theme.dart';
import 'card_header.dart';

class CurriculumHeatmap extends StatelessWidget {
  const CurriculumHeatmap({super.key});

  @override
  Widget build(BuildContext context) {
    final subjects = ['CS101', 'CS201', 'CS301', 'IT205', 'IT310', 'IS402'];
    final rows = [
      _HeatRow('Python', [91, 62, 28, null, null, null]),
      _HeatRow('SQL', [24, null, 88, 67, null, 40]),
      _HeatRow('Cloud', [null, null, null, 18, 31, null]),
      _HeatRow('ML / AI', [null, null, null, null, 22, 59]),
      _HeatRow('Docker', [null, null, null, null, 12, null]),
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
            title: 'Curriculum Coverage Heatmap',
            subtitle: 'How subjects cover industry skills',
            actionLabel: 'Full',
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: 440,
                child: Column(
                  children: [
                    // Header row
                    Row(
                      children: [
                        const SizedBox(width: 52),
                        ...subjects.map((s) => Expanded(
                              child: Text(
                                s,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AppColors.textMuted,
                                  fontSize: 9,
                                ),
                              ),
                            )),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Data rows
                    ...rows.map((row) => _HeatmapRow(row: row)),
                    const SizedBox(height: 14),
                    // Legend
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _LegendItem(color: AppColors.green.withOpacity(0.85), label: 'High'),
                        const SizedBox(width: 14),
                        _LegendItem(color: AppColors.green.withOpacity(0.3), label: 'Mid'),
                        const SizedBox(width: 14),
                        _LegendItem(color: AppColors.orange.withOpacity(0.5), label: 'Low'),
                        const SizedBox(width: 14),
                        _LegendItem(color: Colors.white.withOpacity(0.03), label: 'None'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeatRow {
  final String skill;
  final List<int?> values;
  const _HeatRow(this.skill, this.values);
}

class _HeatmapRow extends StatelessWidget {
  final _HeatRow row;
  const _HeatmapRow({required this.row});

  _CellStyle _cellStyle(int? value) {
    if (value == null) {
      return _CellStyle(Colors.white.withOpacity(0.03), AppColors.textMuted, 9);
    }
    if (value >= 80) return _CellStyle(AppColors.green.withOpacity(0.85), AppColors.greenLight, 10);
    if (value >= 60) return _CellStyle(AppColors.green.withOpacity(0.5), AppColors.greenLight, 10);
    if (value >= 40) return _CellStyle(AppColors.green.withOpacity(0.3), AppColors.green, 10);
    if (value >= 20) return _CellStyle(AppColors.green.withOpacity(0.2), AppColors.green, 10);
    if (value >= 10) return _CellStyle(AppColors.orange.withOpacity(0.6), AppColors.orangeLight, 10);
    return _CellStyle(AppColors.orange.withOpacity(0.4), AppColors.yellow, 10);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          SizedBox(
            width: 52,
            child: Text(
              row.skill,
              style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
            ),
          ),
          ...row.values.map((val) {
            final style = _cellStyle(val);
            return Expanded(
              child: Container(
                height: 28,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: style.bg,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: Text(
                    val != null ? '$val%' : '—',
                    style: TextStyle(
                      color: style.textColor,
                      fontSize: style.fontSize.toDouble(),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _CellStyle {
  final Color bg, textColor;
  final int fontSize;
  const _CellStyle(this.bg, this.textColor, this.fontSize);
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 10)),
      ],
    );
  }
}
