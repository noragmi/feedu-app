import 'package:feedu/features/instructor_settings/presentation/widgets/logout_button_widget.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/presentation/pages/preferences_feature_widget.dart';
import 'package:feedu/features/student_settings/domain/entities/student_entity.dart';
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_cubit.dart';
import 'package:feedu/features/student_settings/presentation/widgets/student_settings_about_section_widget.dart';
import 'package:feedu/features/student_settings/presentation/widgets/student_settings_info_section_widget.dart';
import 'package:feedu/features/student_settings/presentation/widgets/student_settings_logout_button_widget.dart';
import 'package:feedu/features/student_settings/presentation/widgets/student_settings_profile_header_widget.dart';
import 'package:feedu/features/student_settings/presentation/widgets/student_settings_save_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class StudentSettingsBodyWidget extends HookWidget {
  final StudentEntity student;
  final bool isEditing;
  final bool isSaving;

  const StudentSettingsBodyWidget({
    super.key,
    required this.student,
    required this.isEditing,
    required this.isSaving,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudentSettingsCubit>();

    final emailController = useTextEditingController(text: student.email);
    final githubController = useTextEditingController(
      text: student.github ?? '',
    );

    useEffect(() {
      if (isEditing) {
        emailController.text = student.email;
        githubController.text = student.github ?? '';
      }
      return null;
    }, [isEditing, student.email, student.github]);

    Future<void> handleSave() async {
      final errorMessage = await cubit.saveChanges(
        email: emailController.text.trim(),
        github: githubController.text.trim(),
      );
      if (errorMessage != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
        );
      }
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StudentSettingsProfileHeaderWidget(
            student: student,
            isEditing: isEditing,
            onEditPressed: cubit.enterEditMode,
            onCancelPressed: cubit.cancelEdit,
          ),
          Gap(2.h),
          StudentSettingsInfoSectionWidget(
            student: student,
            isEditing: isEditing,
            emailController: emailController,
            githubController: githubController,
          ),
          Gap(2.h),
          if (isEditing) ...[
            StudentSettingsSaveButtonWidget(
              isSaving: isSaving,
              onPressed: handleSave,
            ),
            Gap(2.h),
          ],
          const PreferencesFeatureWidget(),
          Gap(2.h),
          const StudentSettingsAboutSectionWidget(),
          Gap(3.h),
          const LogoutButtonWidget(),
          Gap(4.h),
        ],
      ),
    );
  }
}
