import 'package:feedu/features/student_dashboard/presentation/widgets/student_dashboard_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class StudentDashboardAppBarWidget extends StatelessWidget {
  const StudentDashboardAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          PopupMenuButton<String>(
            onSelected: (_) {},
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.5.h),
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(40),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Filter Bootcamp',
                    style: TextStyle(color: Colors.white, fontSize: 10.sp),
                  ),
                  Icon(Icons.keyboard_arrow_up, color: Colors.white, size: 4.w),
                ],
              ),
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'Filter', child: Text('Filter')),
              const PopupMenuItem(value: 'Database', child: Text('Database')),
              const PopupMenuItem(value: 'Flutter', child: Text('Flutter')),
            ],
          ),
        ],
      ),
    );
  }
}
