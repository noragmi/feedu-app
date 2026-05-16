import 'package:feedu/core/constants/app_colors.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

/// Logout button. Shows a confirmation dialog before signing out.
/// On confirm: calls cubit.signOut() which signs out from Supabase.
class LogoutButtonWidget extends StatelessWidget {
  const LogoutButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.error.withAlpha(60)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextButton.icon(
          onPressed: () => _confirmSignOut(context),
          icon: const Icon(Icons.logout, color: AppColors.error),
          label: Text(
            'Log Out',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: AppColors.error,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  /// Show a confirmation dialog. If user confirms, call cubit.signOut().
  void _confirmSignOut(BuildContext context) {
    // Capture cubit BEFORE opening the dialog (dialog has a new context)
    final cubit = context.read<InstructorSettingsCubit>();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          // Cancel: just close the dialog
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          // Confirm: trigger sign out
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              cubit.signOut();
              // TODO: navigate to login screen
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }
}
