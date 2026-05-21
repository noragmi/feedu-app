import 'package:feedu/features/dashboard_instructor/sub/grade_student/presentation/pages/grade_student_feature_widget.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/pages/performance_feature_widget.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/presentation/pages/skill_breakdown_feature_widget.dart';
import 'package:flutter/material.dart';

class DashboardInstructorWidget extends StatelessWidget {
  const DashboardInstructorWidget({super.key, required this.filter});
  final String filter;
  //filter
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          //here i pass the filter to change
          Text('data'),
          SkillBreakdownFeatureWidget(),// not worked yet
          Text('data'),
          GradeStudentFeatureWidget(),// not worked yet
          Text('data2'),
          //performance grade for each student
        PerformanceFeatureWidget(
  bootcampId: 'a697e09e-b5a2-4117-9026-01c1dcff5ea0',
), //need to change the data 
          Text('data3'),
        ],
      ),
    );
  }
}
