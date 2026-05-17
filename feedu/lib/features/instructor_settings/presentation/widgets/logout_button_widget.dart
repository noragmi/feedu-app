import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/core/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:feedu/core/constants/app_colors.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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
          onPressed: () async {
            //add the show dialog are you sure you want to log out??
            await Supabase.instance.client.auth.signOut();
            UserService().setUser = null;
            if (context.mounted) {
              context.go(Routes.splash);
            }
          },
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
}
