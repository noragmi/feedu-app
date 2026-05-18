import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_state.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/about_section_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/info_section_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/logout_button_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/profile_header_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/save_button_widget.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/presentation/pages/preferences_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class InstructorSettingsFeatureScreen extends HookWidget {
  const InstructorSettingsFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<InstructorSettingsCubit>();
    useEffect(() {
      cubit.getCurrentInstructor();
      return null;
    }, const []);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: BlocBuilder<InstructorSettingsCubit, InstructorSettingsState>(
          builder: (context, state) {
            if (state is InstructorSettingsLoadingState ||
                state is InstructorSettingsInitialState) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is InstructorSettingsErrorState) {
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

            if (state is InstructorSettingsSuccessState) {
              return _SettingsBody(
                instructor: state.instructor,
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

// HookWidget for controller management without StatefulWidget.
class _SettingsBody extends HookWidget {
  final InstructorEntity instructor;
  final bool isEditing;
  final bool isSaving;

  const _SettingsBody({
    required this.instructor,
    required this.isEditing,
    required this.isSaving,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<InstructorSettingsCubit>();

    final firstNameController = useTextEditingController(
      text: instructor.firstName,
    );
    final lastNameController = useTextEditingController(
      text: instructor.lastName,
    );
    final emailController = useTextEditingController(text: instructor.email);

    // Reset controllers when entering edit mode or instructor data changes.
    useEffect(
      () {
        if (isEditing) {
          firstNameController.text = instructor.firstName;
          lastNameController.text = instructor.lastName;
          emailController.text = instructor.email;
        }
        return null;
      },
      [isEditing, instructor.firstName, instructor.lastName, instructor.email],
    );

    Future<void> handleSave() async {
      final errorMessage = await cubit.saveChanges(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        email: emailController.text.trim(),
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
          ProfileHeaderWidget(
            instructor: instructor,
            isEditing: isEditing,
            onEditPressed: cubit.enterEditMode,
            onCancelPressed: cubit.cancelEdit,
          ),
          Gap(2.h),
          InfoSectionWidget(
            instructor: instructor,
            isEditing: isEditing,
            firstNameController: firstNameController,
            lastNameController: lastNameController,
            emailController: emailController,
          ),
          Gap(2.h),
          if (isEditing) ...[
            SaveButtonWidget(isSaving: isSaving, onPressed: handleSave),
            Gap(2.h),
          ],
          const PreferencesFeatureWidget(),
          Gap(2.h),
          const AboutSectionWidget(),
          Gap(3.h),
          const LogoutButtonWidget(),
          Gap(4.h),
        ],
      ),
    );
  }
}
