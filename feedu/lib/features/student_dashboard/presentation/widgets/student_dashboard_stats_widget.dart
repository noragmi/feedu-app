import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class StudentDashboardStatsWidget extends StatelessWidget {
  const StudentDashboardStatsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.assignment_outlined,
                  iconColor: Colors.green,
                  label: 'Submission',
                  value: '23',
                  valueColor: Colors.green,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: _StatCard(
                  icon: Icons.person_off_outlined,
                  iconColor: Colors.pink,
                  label: 'Absent',
                  value: '4%',
                  valueColor: Colors.pink,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.star_outline,
                  iconColor: Colors.orange,
                  label: 'late/tardiness',
                  value: '2',
                  valueColor: Colors.orange,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: _StatCard(
                  icon: Icons.warning_amber_outlined,
                  iconColor: Colors.red,
                  label: 'Total Alert',
                  value: '1',
                  valueColor: Colors.red,
                  subtitle: 'check the Alert section',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final Color valueColor;
  final String? subtitle;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.valueColor,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 6),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: iconColor.withAlpha(25),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 5.w),
          ),
          SizedBox(height: 1.h),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontWeight: FontWeight.bold,
              fontSize: 14.sp,
            ),
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              style: TextStyle(color: Colors.red, fontSize: 8.sp),
              textAlign: TextAlign.center,
            ),
        ],
      ),
    );
  }
}
