import 'package:flutter/material.dart';
import 'package:feedu/core/constants/app_colors.dart';

class LogoutButtonWidget extends StatelessWidget {
  const LogoutButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListTile(
        leading: const Icon(Icons.logout, color: AppColors.error),
        title: Text(
          'Log Out',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge!.copyWith(color: AppColors.error),
        ),
        onTap: () {},
      ),
    );
  }
}
