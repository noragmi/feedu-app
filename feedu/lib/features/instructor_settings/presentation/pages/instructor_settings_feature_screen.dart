import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/profile_header_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/info_section_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/settings_section_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/about_section_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/logout_button_widget.dart';
import 'package:gap/gap.dart';

class InstructorSettingsFeatureScreen extends StatelessWidget {
  const InstructorSettingsFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = context.read<InstructorSettingsCubit>();

    return Scaffold(
      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: false,
        content: ProfileHeaderWidget(),
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ProfileHeaderWidget(),
              Gap(16),
              InfoSectionWidget(),
              Gap(16),
              SettingsSectionWidget(),
              Gap(16),
              AboutSectionWidget(),
              Gap(24),
              LogoutButtonWidget(),
              Gap(32),
            ],
          ),
        ),
      ),
    );
  }
}
