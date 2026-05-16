import 'package:feedu/core/constants/app_colors.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';

/// Logout button. Shows a confirmation dialog before signing out.
/// On confirm: signs out from Supabase, then navigates to Role Selection.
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

  /// Shows a confirmation dialog. On confirm: signs out + navigates.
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
          // Confirm: sign out then navigate to role selection
          TextButton(
            onPressed: () async {
              // Close the dialog first
              Navigator.pop(dialogContext);
              // Sign out from Supabase (clears auth session)
              await cubit.signOut();
              // Navigate to role selection (replaces the stack so user can't go back)
              if (context.mounted) {
                context.go(Routes.roleSelection);
              }
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }
}
