import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class StudentSettingsLogoutButtonWidget extends StatelessWidget {
  const StudentSettingsLogoutButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.red.withAlpha(60)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.logout, color: Colors.red),
          label: Text(
            'Log Out',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Colors.red,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
