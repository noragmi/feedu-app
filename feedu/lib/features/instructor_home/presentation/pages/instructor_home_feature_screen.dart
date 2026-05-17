import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/features/instructor_home/presentation/widgets/instructor_app_bar_widget.dart';
import 'package:feedu/features/instructor_home/sub/manage_classroom/presentation/pages/manage_classroom_feature_widget.dart';
import 'package:feedu/features/instructor_home/sub/post_alert/presentation/pages/post_alert_feature_widget.dart';
import 'package:feedu/features/instructor_home/sub/post_grade/presentation/pages/post_grade_feature_widget.dart';
import 'package:feedu/features/instructor_home/sub/post_task/presentation/pages/post_task_feature_widget.dart';
import 'package:feedu/features/sub/qr_code_generator/presentation/pages/qr_code_generator_feature_widget.dart';
import 'package:feedu/features/sub/sacnner_camera/presentation/pages/sacnner_camera_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_home/presentation/cubit/instructor_home_cubit.dart';
import 'package:gap/gap.dart';

class InstructorHomeFeatureScreen extends StatelessWidget {
  const InstructorHomeFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<InstructorHomeCubit>();

    return Scaffold(
      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: false,
        content: InstructorAppBarWidget(),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                SacnnerCameraFeatureWidget(),
                Gap(16),
                QrCodeGeneratorFeatureWidget(),
                Text(
                  "Quick Actions",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
               
                Gap(8),
                Table(
                  children: [
                    TableRow(
                      children: [
                        PostGradeFeatureWidget(), //replace this with Post Grade sub-feature
                        PostTaskFeatureWidget(), //replace this with Post Task sub-feature
                      ],
                    ),
                    TableRow(
                      children: [
                        ManageClassroomFeatureWidget(), //replace this with Manage Classrooms sub-feature
                        PostAlertFeatureWidget(), //replace this Post Alert sub-feature
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
