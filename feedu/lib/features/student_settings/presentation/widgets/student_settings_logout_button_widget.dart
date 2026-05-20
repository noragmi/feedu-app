import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/core/navigation/app_router.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/core/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
/*
class StudentSettingsLogoutButtonWidget extends StatelessWidget {
  const StudentSettingsLogoutButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.red.withValues(alpha: 0.25)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextButton.icon(
          onPressed: () => _confirmLogout(context),
            //add the show dialog are you sure you want to log out??
          /*  UserService().setUser = null;
            if (context.mounted) {
              context.go(Routes.splash);
            }
          },*/
          icon: const Icon(Icons.logout, color: Colors.red),
          label: Text(
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Colors.red,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    // Capture cubit BEFORE opening dialog to avoid stale context.
    final cubit = context.read<StudentSettingsCubit>();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Log_Out'.tr()),
        content: Text('Logout_Confirmation'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text('Cancel'.tr()),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              await cubit.signOut();
              if (context.mounted) {
                // Clear stack and go to role selection.
                context.go(Routes.roleSelection);
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text('Log_Out'.tr()),
          ),
        ],
      ),
    );
  }
}
*/