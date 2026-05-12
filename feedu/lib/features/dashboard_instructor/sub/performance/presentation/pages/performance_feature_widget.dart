import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/cubit/performance_cubit.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PerformanceFeatureWidget extends StatelessWidget {
  const PerformanceFeatureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final weeks = ['W14', 'W13', 'W12', 'W11', 'W10', 'W9', 'W8', 'W7'];
    final scores = [95.0, 86.0, 95.0, 80.0, 86.0, 86.0, 86.0, 80.0];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Last 8 weeks',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Weekly Performance',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 170,
                  child: BarChart(
                    BarChartData(
                      maxY: 100,
                      minY: 0,
                      gridData: const FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                      titlesData: FlTitlesData(
                        leftTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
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
                            reservedSize: 32,
                            getTitlesWidget: (value, meta) {
                              final index = value.toInt();

                              if (index < 0 || index >= weeks.length) {
                                return const SizedBox();
                              }

                              return Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(
                                  weeks[index],
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      barGroups: List.generate(scores.length, (index) {
                        return BarChartGroupData(
                          x: index,
                          barRods: [
                            BarChartRodData(
                              toY: scores[index],
                              width: 34,
                              color: index == 0
                                  ? const Color(0xff0B74D1)
                                  : const Color(0xffCDEAFF),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ],
                        );
                      }),
                    ),
                  ),
                ),

                Divider(color: Colors.grey.shade300),

                const SizedBox(height: 12),

                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _InfoItem(value: '4% ↑', title: 'Trend', color: Color(0xff0B74D1)),
                    _InfoItem(value: '83', title: 'Lowest', color: Colors.orange),
                    _InfoItem(value: '88', title: 'Average', color: Colors.green),
                    _InfoItem(value: '95', title: 'Best', color: Color(0xff0B74D1)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  const _InfoItem({
    required this.value,
    required this.title,
    required this.color,
  });

  final String value;
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
/*
class PerformanceFeatureWidget extends StatelessWidget {
  const PerformanceFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PerformanceCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<PerformanceCubit>();
          return Column(
   crossAxisAlignment:  CrossAxisAlignment.center,
            children: [
          Text("this for test the widget its work correctly 33333")
              ],
            );
        },
      ),
    );
  }
}*/
