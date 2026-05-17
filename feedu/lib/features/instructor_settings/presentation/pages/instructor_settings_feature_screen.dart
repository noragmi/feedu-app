import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_state.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/about_section_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/info_section_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/logout_button_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/profile_header_widget.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/presentation/pages/preferences_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

// Main instructor settings screen.
// Uses global singleton cubit - data is cached after first load.
class InstructorSettingsFeatureScreen extends HookWidget {
  const InstructorSettingsFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Trigger fetch on first build only. Guard inside cubit prevents re-fetch.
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
            // Loading: only shown if data not cached yet.
            if (state is InstructorSettingsLoadingState ||
                state is InstructorSettingsInitialState) {
              return const Center(child: CircularProgressIndicator());
            }

            // Error: show message.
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

            // Success: show full UI with cached data.
            if (state is InstructorSettingsSuccessState) {
              return _SettingsBody(instructor: state.instructor);
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

// Settings content, shown only when profile is loaded.
class _SettingsBody extends StatelessWidget {
  final InstructorEntity instructor;

  const _SettingsBody({required this.instructor});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileHeaderWidget(instructor: instructor),
          Gap(2.h),
          InfoSectionWidget(instructor: instructor),
          Gap(2.h),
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
