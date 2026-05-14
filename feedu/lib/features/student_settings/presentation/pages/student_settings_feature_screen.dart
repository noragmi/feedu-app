import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_cubit.dart';
import 'package:feedu/features/student_settings/presentation/widgets/student_settings_profile_header_widget.dart';
import 'package:feedu/features/student_settings/presentation/widgets/student_settings_info_section_widget.dart';
import 'package:feedu/features/student_settings/presentation/widgets/student_settings_section_widget.dart';
import 'package:feedu/features/student_settings/presentation/widgets/student_settings_about_section_widget.dart';
import 'package:feedu/features/student_settings/presentation/widgets/student_settings_logout_button_widget.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class StudentSettingsFeatureScreen extends StatelessWidget {
  const StudentSettingsFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = context.read<StudentSettingsCubit>();

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(overscroll: false),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StudentSettingsProfileHeaderWidget(),
                Gap(2.h),
                StudentSettingsInfoSectionWidget(),
                Gap(2.h),
                StudentSettingsSectionWidget(),
                Gap(2.h),
                StudentSettingsAboutSectionWidget(),
                Gap(3.h),
                StudentSettingsLogoutButtonWidget(),
                Gap(4.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
