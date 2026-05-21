import 'package:feedu/features/dashboard_instructor/sub/performance/domain/entities/performance_entity.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BarCharWidget extends StatelessWidget {
  const BarCharWidget({
    super.key,
    required this.students,
  });

  final List<PerformanceEntity> students;

  @override
  Widget build(BuildContext context) {
    final maxGrade = students
        .map((student) => student.totalGrade.toDouble())
        .reduce((a, b) => a > b ? a : b);

    final chartMaxY = maxGrade <= 100 ? 100.0 : maxGrade + 20;

    return SizedBox(
      height: 260,
      child: BarChart(
        BarChartData(
          maxY: chartMaxY,
          minY: 0,
          alignment: BarChartAlignment.spaceAround,
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: chartMaxY / 4,
            getDrawingHorizontalLine: (value) {
              return const FlLine(
                color: Color(0xffEEF0F6),
                strokeWidth: 1,
              );
            },
          ),
          borderData: FlBorderData(show: false),
          barTouchData: BarTouchData(
            enabled: true,
            touchTooltipData: BarTouchTooltipData(
              fitInsideHorizontally: true,
              fitInsideVertically: true,
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final student = students[group.x.toInt()];

                return BarTooltipItem(
                  '${student.fullName}\n',
                  const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                  children: [
                    TextSpan(
                      text: 'Total: ${student.totalGrade.round()}\n',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                    ),
                    TextSpan(
                      text: 'Tasks: ${student.gradedTasksCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 34,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toInt().toString(),
                    style: const TextStyle(
                      color: Color(0xff8A90A2),
                      fontSize: 10,
                    ),
                  );
                },
              ),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 44,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();

                  if (index < 0 || index >= students.length) {
                    return const SizedBox.shrink();
                  }

                  final student = students[index];

                  final name = student.firstName.length > 6
                      ? '${student.firstName.substring(0, 6)}...'
                      : student.firstName;

                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Transform.rotate(
                      angle: -0.45,
                      child: Text(
                        name,
                        style: const TextStyle(
                          color: Color(0xff7C8195),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          barGroups: List.generate(students.length, (index) {
            final student = students[index];

            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: student.totalGrade.toDouble(),
                  width: 24,
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Color(0xff6A5AE0),
                      Color(0xff9D7CFF),
                    ],
                  ),
                  backDrawRodData: BackgroundBarChartRodData(
                    show: true,
                    toY: chartMaxY,
                    color: Color(0xffF0F2FA),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}