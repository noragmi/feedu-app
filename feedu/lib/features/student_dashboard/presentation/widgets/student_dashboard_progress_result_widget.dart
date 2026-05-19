import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class StudentDashboardProgressResultWidget extends StatelessWidget {
  const StudentDashboardProgressResultWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {'label': 'Dart OOP', 'percent': 0.90, 'color': Colors.green},
      {'label': 'Bloc\\State Management', 'percent': 0.40, 'color': Colors.red},
      {'label': 'Clean Architecture', 'percent': 0.85, 'color': Colors.purple},
      {'label': 'Singleton', 'percent': 0.70, 'color': Colors.blue},
      {'label': 'UI', 'percent': 0.0, 'color': Colors.yellow},
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 6),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Progress and Result :',
              style: Theme.of(
                context,
              ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 2.h),
            ...items.map(
              (item) => Padding(
                padding: EdgeInsets.only(bottom: 1.5.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item['label'],
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        Text(
                          '${(item['percent'] * 100).toInt()}%',
                          style: TextStyle(
                            color: item['color'],
                            fontWeight: FontWeight.bold,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 0.5.h),
                    LinearProgressIndicator(
                      value: item['percent'],
                      backgroundColor: Colors.grey.shade200,
                      color: item['color'],
                      minHeight: 6,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
