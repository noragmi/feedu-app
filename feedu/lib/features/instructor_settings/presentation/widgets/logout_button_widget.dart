import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/core/constants/app_colors.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';


// Logout button with confirmation dialog.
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
       /*   onPressed: () async {
            //add the show dialog are you sure you want to log out??
            await Supabase.instance.client.auth.signOut();
            UserService().setUser = null;
            if (context.mounted) {
              context.go(Routes.splash);
            }
          },*/
          icon: const Icon(Icons.logout, color: AppColors.error),
          label: Text(
            'Log_Out'.tr(),
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: AppColors.error,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  // Show confirmation dialog, then sign out + navigate.
  void _confirmSignOut(BuildContext context) {
    final cubit = context.read<InstructorSettingsCubit>();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Log_Out'.tr()),
        content: Text('Logout_Confirmation'.tr()),
        actions: [
          // Cancel button.
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text('Cancel'.tr()),
          ),
          // Confirm button.
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              await cubit.signOut();
              if (context.mounted) {
                context.go(Routes.roleSelection);
              }
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: Text('Log_Out'.tr()),
          ),
        ],
      ),
    );
  }
}
