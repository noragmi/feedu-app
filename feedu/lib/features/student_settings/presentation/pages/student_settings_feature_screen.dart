import 'package:feedu/features/instructor_settings/sub/preferences/presentation/pages/preferences_feature_widget.dart';
import 'package:feedu/features/student_settings/domain/entities/student_entity.dart';
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_cubit.dart';
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_state.dart';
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

class StudentSettingsFeatureScreen extends HookWidget {
  const StudentSettingsFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudentSettingsCubit>();
    useEffect(() {
      cubit.getCurrentStudent();
      return null;
    }, const []);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: BlocBuilder<StudentSettingsCubit, StudentSettingsState>(
          builder: (context, state) {
            if (state is StudentSettingsLoadingState ||
                state is StudentSettingsInitialState) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is StudentSettingsErrorState) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(4.w),
                  child: Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              );
            }

            if (state is StudentSettingsSuccessState) {
              return _SettingsBody(
                student: state.student,
                isEditing: state.isEditing,
                isSaving: state.isSaving,
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

// HookWidget so we can use useTextEditingController + useEffect.
class _SettingsBody extends HookWidget {
  final StudentEntity student;
  final bool isEditing;
  final bool isSaving;

  const _SettingsBody({
    required this.student,
    required this.isEditing,
    required this.isSaving,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudentSettingsCubit>();

    // Controllers persist across rebuilds (managed by hooks).
    final emailController = useTextEditingController(text: student.email);
    final githubController = useTextEditingController(
      text: student.github ?? '',
    );

    // Reset controllers whenever edit mode opens or student data changes.
    useEffect(() {
      if (isEditing) {
        emailController.text = student.email;
        githubController.text = student.github ?? '';
      }
      return null;
    }, [isEditing, student.email, student.github]);

    // Called when Save button is tapped.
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
          // Save button shows only in edit mode.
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
          const StudentSettingsLogoutButtonWidget(),
          Gap(4.h),
        ],
      ),
    );
  }
}
