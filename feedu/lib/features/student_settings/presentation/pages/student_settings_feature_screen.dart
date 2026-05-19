import 'package:feedu/features/student_settings/presentation/cubit/student_settings_cubit.dart';
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_state.dart';
import 'package:feedu/features/student_settings/presentation/widgets/student_settings_body_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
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
              return StudentSettingsBodyWidget(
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
