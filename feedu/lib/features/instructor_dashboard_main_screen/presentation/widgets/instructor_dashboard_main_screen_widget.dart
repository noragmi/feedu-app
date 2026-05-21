import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/pages/performance_feature_widget.dart';
import 'package:feedu/features/instructor_dashboard/presentation/widgets/card_info_dashboard.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/presentation/pages/top_less_student_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class InstructorDashboardMainScreenWidget extends StatelessWidget {
  const InstructorDashboardMainScreenWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // this widget must be change
              // the grade task should be check
              CardInfoDashboard(
                title: 'Pending Grade',
                value:
                    '7', // this bart changeable the un graded task is det here
                subtitle: 'Need review',
                color: Color(0xffFF7A1A),
                icon: Icons.add_box_outlined,
              ),

              // the total grade it submmited
              CardInfoDashboard(
                title: 'Class Average',
                value: '84%',
                subtitle: 'Grade submission',
                color: Color(0xff25B96F),
                icon: Icons.bolt_outlined,
              ),
            ],
          ),
          TopLessStudentFeatureWidget(
            bootcampId: 'a697e09e-b5a2-4117-9026-01c1dcff5ea0',
            isTop: true,
          ),

          TopLessStudentFeatureWidget(
            bootcampId: 'a697e09e-b5a2-4117-9026-01c1dcff5ea0',
            isTop: false,
          ),

          PerformanceFeatureWidget(
            bootcampId: 'a697e09e-b5a2-4117-9026-01c1dcff5ea0',
          ),
          Gap(200),
        ],
      ),
    );
  }
}
