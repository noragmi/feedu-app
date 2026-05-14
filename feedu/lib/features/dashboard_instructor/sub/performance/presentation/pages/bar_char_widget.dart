import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BarCharWidget  extends StatelessWidget {
  const BarCharWidget({super.key, required this.scores, required this.weeks});

  final List<double> scores;
  final List<String> weeks;
  @override
  Widget build(BuildContext context) {
    return  SizedBox(
                  height: 170,
                  child: BarChart(
                    BarChartData(
                      maxY: 100,
                      minY: 0,
                      gridData:  FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                      titlesData: FlTitlesData(
                        leftTitles:  AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        // rightTitles:  AxisTitles(
                        //   sideTitles: SideTitles(showTitles: false),
                        // ),
                        topTitles:  AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 32,
                            getTitlesWidget: (value, meta) {
                              final index = value.toInt();

                              if (index < 0 || index >= weeks.length) {
                                return  SizedBox();
                              }

                              return Padding(
                                padding:  EdgeInsets.only(top: 8),
                                child: Text(
                                  weeks[index],
                                  style:  TextStyle(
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
                );
  }
}