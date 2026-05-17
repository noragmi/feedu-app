import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/core/constants/app_colors.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/domain/entities/preferences_entity.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/presentation/cubit/preferences_cubit.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/presentation/cubit/preferences_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

// Settings section: Dark Mode, Language, Notifications.
// Uses global PreferencesCubit + tr() for translations.
class PreferencesFeatureWidget extends StatelessWidget {
  const PreferencesFeatureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PreferencesCubit, PreferencesState>(
      builder: (context, state) {
        if (state is PreferencesLoadedState) {
          return _PreferencesContent(preferences: state.preferences);
        }
        return _PreferencesContent(preferences: PreferencesEntity.defaults());
      },
    );
  }
}

class _PreferencesContent extends StatelessWidget {
  final PreferencesEntity preferences;

  const _PreferencesContent({required this.preferences});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PreferencesCubit>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 'Settings' translated.
          Text('Settings'.tr(), style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 1.h),

          // Dark Mode toggle
          _SettingsRow(
            icon: Icons.dark_mode_outlined,
            label: 'Dark_Mode'.tr(),
            trailing: Switch(
              value: preferences.isDarkMode,
              onChanged: (_) => cubit.toggleDarkMode(),
            ),
          ),
          Divider(color: Theme.of(context).dividerColor),

          // Language dropdown
          _SettingsRow(
            icon: Icons.language_outlined,
            label: 'Language'.tr(),
            trailing: DropdownButton<String>(
              value: preferences.language,
              underline: const SizedBox(),
              items: [
                DropdownMenuItem(value: 'en', child: Text('English'.tr())),
                DropdownMenuItem(value: 'ar', child: Text('Arabic'.tr())),
              ],
              onChanged: (val) {
                if (val != null) cubit.changeLanguage(val);
              },
            ),
          ),
          Divider(color: Theme.of(context).dividerColor),

          // Notifications toggle
          _SettingsRow(
            icon: Icons.notifications_outlined,
            label: 'Notifications'.tr(),
            trailing: Switch(
              value: preferences.notificationsEnabled,
              onChanged: (_) => cubit.toggleNotifications(),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget trailing;

  const _SettingsRow({
    required this.icon,
    required this.label,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.textSecondary, size: 5.w),
        SizedBox(width: 4.w),
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.bodyLarge),
        ),
        trailing,
      ],
    );
  }
}
