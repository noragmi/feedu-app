import 'package:feedu/core/constants/app_colors.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

/// Displays instructor's avatar, full name, and role-bootcamp.
/// Data is passed in via the [instructor] parameter from the parent cubit.
class ProfileHeaderWidget extends StatelessWidget {
  final InstructorEntity instructor;

  const ProfileHeaderWidget({super.key, required this.instructor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Blue header background with edit button (top-right)
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 15.h,
              width: double.infinity,
              color: AppColors.primary,
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: EdgeInsets.all(2.w),
                  child: IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white),
                    onPressed: () {
                      // TODO: navigate to edit profile screen
                    },
                  ),
                ),
              ),
            ),
            // Avatar overlapping the bottom of the blue header
            Positioned(
              bottom: -5.h,
              left: 4.w,
              child: CircleAvatar(
                radius: 5.h,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 4.5.h,
                  backgroundColor: AppColors.primary.withAlpha(40),
                  child: Text(
                    // Show initials e.g. "FA" instead of full name
                    instructor.initials,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        // Space below avatar
        Gap(7.h),

        // Instructor name and role
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Full name e.g. "Fahad Alazmi"
              Text(
                instructor.fullName,
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Gap(0.5.h),
              // Role + bootcamp e.g. "Instructor - Flutter"
              Text(
                instructor.roleAndBootcamp,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
