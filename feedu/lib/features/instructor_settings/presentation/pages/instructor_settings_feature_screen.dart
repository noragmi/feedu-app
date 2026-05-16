import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_state.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/about_section_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/info_section_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/logout_button_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/profile_header_widget.dart';
import 'package:feedu/features/instructor_settings/presentation/widgets/settings_section_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:get_it/get_it.dart';
import 'package:sizer/sizer.dart';

/// Main instructor settings screen.
/// Provides the cubit and fetches profile on init,
/// then renders UI based on state (loading / success / error).
class InstructorSettingsFeatureScreen extends StatelessWidget {
  const InstructorSettingsFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Create cubit and immediately fetch instructor profile
      create: (_) =>
          GetIt.I.get<InstructorSettingsCubit>()..getCurrentInstructor(),
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: SafeArea(
          child: BlocBuilder<InstructorSettingsCubit, InstructorSettingsState>(
            builder: (context, state) {
              // Loading or initial state: show spinner
              if (state is InstructorSettingsLoadingState ||
                  state is InstructorSettingsInitialState) {
                return const Center(child: CircularProgressIndicator());
              }

              // Error state: show error message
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

              // Success state: show full settings UI with real data
              if (state is InstructorSettingsSuccessState) {
                return _SettingsBody(instructor: state.instructor);
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}

/// The actual settings content, shown only when profile is loaded.
/// Receives [instructor] and passes it down to widgets that need it.
class _SettingsBody extends StatelessWidget {
  final InstructorEntity instructor;

  const _SettingsBody({required this.instructor});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile (avatar + name + role)
          ProfileHeaderWidget(instructor: instructor),
          Gap(2.h),

          // Email + join date
          InfoSectionWidget(instructor: instructor),
          Gap(2.h),

          // Theme / Language / Notifications toggles
          // TODO: convert into sub-feature with its own cubit
          const SettingsSectionWidget(),
          Gap(2.h),

          // App version + about info
          const AboutSectionWidget(),
          Gap(3.h),

          // Sign out button
          const LogoutButtonWidget(),
          Gap(4.h),
        ],
      ),
    );
  }
}
