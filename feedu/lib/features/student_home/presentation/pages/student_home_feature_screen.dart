import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/features/student_home/presentation/cubit/student_home_cubit.dart';
import 'package:feedu/features/student_home/presentation/widgets/student_app_bar_widget.dart';
import 'package:feedu/features/student_home/presentation/widgets/leaderboard_section_widget.dart';
import 'package:feedu/features/student_home/sub/latest_tasks/presentation/pages/latest_tasks_feature_widget.dart';
import 'package:feedu/features/student_home/presentation/widgets/initiatives_section_widget.dart';
import 'package:feedu/features/student_home/presentation/widgets/alerts_section_widget.dart';
import 'package:feedu/features/sub/scanner_camera/presentation/pages/scanner_camera_feature_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class StudentHomeFeatureScreen extends StatelessWidget {
  const StudentHomeFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<StudentHomeCubit>();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: CustomAppBarWidget(
        isStudent: true,
        canNavigateBack: false,
        content: StudentAppBarWidget(),
      ),
      body: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(overscroll: false),
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          padding: EdgeInsets.all(2.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScannerCameraFeatureWidget(),
              Gap(2.h),
              LeaderboardSectionWidget(),
              Gap(2.h),
              LatestTasksFeatureWidget(),
              Gap(6.h),
              InitiativesSectionWidget(),
              Gap(6.h),
              AlertsSectionWidget(),
              Gap(6.h),
            ],
          ),
        ),
      ),
    );
  }
}
