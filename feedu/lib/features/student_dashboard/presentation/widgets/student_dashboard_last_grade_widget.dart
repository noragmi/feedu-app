import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class StudentDashboardLastGradeWidget extends StatelessWidget {
  const StudentDashboardLastGradeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> grades = [
      {
        'category': 'Lab',
        'categoryColor': Colors.blue,
        'title': 'Meet a flora',
        'status': 'Reject',
        'statusColor': Colors.red,
      },
      {
        'category': 'Lab',
        'categoryColor': Colors.blue,
        'title': 'flutter bloc',
        'status': 'Reject',
        'statusColor': Colors.red,
      },
      {
        'category': 'capstone 1',
        'categoryColor': Colors.purple,
        'title': 'capston 1',
        'status': 'Not Submitted',
        'statusColor': Colors.grey,
      },
      {
        'category': 'Weekend Project',
        'categoryColor': Colors.orange,
        'title': 'habit',
        'status': 'Accept',
        'statusColor': Colors.green,
      },
      {
        'category': 'Lab',
        'categoryColor': Colors.blue,
        'title': 'talabat',
        'status': 'Reject',
        'statusColor': Colors.red,
      },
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
              'Last Grade :',
              style: Theme.of(
                context,
              ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 1.h),
            ...grades.map(
              (grade) => Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 1.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 2.w,
                            vertical: 0.3.h,
                          ),
                          decoration: BoxDecoration(
                            color: (grade['categoryColor'] as Color).withAlpha(
                              25,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            grade['category'],
                            style: TextStyle(
                              color: grade['categoryColor'],
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              grade['title'],
                              style: Theme.of(context).textTheme.bodyLarge!
                                  .copyWith(fontWeight: FontWeight.bold),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 2.w,
                                vertical: 0.3.h,
                              ),
                              decoration: BoxDecoration(
                                color: (grade['statusColor'] as Color)
                                    .withAlpha(25),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                grade['status'],
                                style: TextStyle(
                                  color: grade['statusColor'],
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Divider(color: Colors.grey.shade200),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
