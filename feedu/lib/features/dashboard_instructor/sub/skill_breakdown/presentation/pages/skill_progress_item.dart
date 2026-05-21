import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/entities/skill_breakdown_entity.dart';
class SkillProgressItem extends StatelessWidget {
  const SkillProgressItem({
    super.key,
    required this.skill,
  });
// by ai  do the  analysis 
  final SkillBreakdownEntity skill;

  Color get progressColor {
    if (skill.percentage >= 90) return Colors.green;
    if (skill.percentage >= 80) return Colors.deepPurple;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    final changeColor = skill.isUp ? Colors.green : Colors.red;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                skill.title,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            const SizedBox(width: 12),

            Text(
              "${skill.percentage}%",
              style: TextStyle(
                color: progressColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        LinearPercentIndicator(
          padding: EdgeInsets.zero,
          lineHeight: 12,
          percent: skill.percentage / 100,
          backgroundColor: Colors.grey.shade200,
          progressColor: progressColor,
          barRadius: const Radius.circular(30),
        ),

        const SizedBox(height: 8),

        Align(
          alignment: Alignment.centerRight,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "this week ${skill.weeklyChange}%",
                style: TextStyle(
                  color: changeColor,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                skill.isUp ? Icons.arrow_upward : Icons.arrow_downward,
                color: changeColor,
                size: 16,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
