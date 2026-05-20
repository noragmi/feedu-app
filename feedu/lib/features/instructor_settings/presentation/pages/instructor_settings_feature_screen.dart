import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_state.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/settings_body_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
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
              return SettingsBodyWidget(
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

