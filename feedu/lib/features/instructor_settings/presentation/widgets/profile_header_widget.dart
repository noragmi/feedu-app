import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/core/constants/app_colors.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class ProfileHeaderWidget extends StatelessWidget {
  final InstructorEntity instructor;
  final bool isEditing;
  final VoidCallback onEditPressed;
  final VoidCallback onCancelPressed;

  const ProfileHeaderWidget({
    super.key,
    required this.instructor,
    required this.isEditing,
    required this.onEditPressed,
    required this.onCancelPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 15.h,
              width: double.infinity,
              color: const Color.fromARGB(255, 23, 24, 85),
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: EdgeInsets.all(2.w),
                  child: IconButton(
                    icon: Icon(
                      isEditing ? Icons.close : Icons.edit,
                      color: Colors.white,
                    ),
                    onPressed: isEditing ? onCancelPressed : onEditPressed,
                  ),
                ),
              ),
            ),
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
        Gap(7.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                instructor.fullName,
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Gap(0.5.h),
              Text(
                '${'Instructor'.tr()} - ${instructor.bootcampName}',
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
