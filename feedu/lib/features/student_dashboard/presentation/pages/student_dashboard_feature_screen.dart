import 'package:feedu/features/student_dashboard/presentation/cubit/student_dashboard_cubit.dart';
import 'package:feedu/features/student_dashboard/presentation/widgets/circular_percent_leading_widget.dart';
import 'package:feedu/features/student_dashboard/presentation/widgets/student_dashboard_app_bar_widget.dart';
import 'package:feedu/features/student_dashboard/presentation/widgets/student_dashboard_progress_widget.dart';
import 'package:feedu/features/student_dashboard/presentation/widgets/student_dashboard_stats_widget.dart';
import 'package:feedu/features/student_dashboard/presentation/widgets/student_dashboard_progress_result_widget.dart';
import 'package:feedu/features/student_dashboard/presentation/widgets/student_dashboard_last_grade_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class StudentDashboardFeatureScreen extends StatelessWidget {
  const StudentDashboardFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = context.read<StudentDashboardCubit>();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        leadingWidth: 20.w,
        shape: RoundedRectangleBorder(
          borderRadius: .vertical(bottom: Radius.circular(32)),
        ),
        toolbarHeight: 100,
        backgroundColor: Color(0xFF5C3DBB),
        centerTitle: true,

        title: StudentDashboardProgressWidget(),
        leading: CircularPercentLeadingWidget(),
        actions: [StudentDashboardAppBarWidget()],
      ),
      body: SafeArea(
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(overscroll: false),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(2.h),
                StudentDashboardStatsWidget(),
                Gap(2.h),
                StudentDashboardProgressResultWidget(),
                Gap(2.h),
                StudentDashboardLastGradeWidget(),
                Gap(4.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
