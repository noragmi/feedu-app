import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/features/student_settings/domain/entities/student_entity.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class StudentSettingsProfileHeaderWidget extends StatelessWidget {
  final StudentEntity student;
  final bool isEditing;
  final VoidCallback onEditPressed;
  final VoidCallback onCancelPressed;

  const StudentSettingsProfileHeaderWidget({
    super.key,
    required this.student,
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
              color: Colors.deepPurple,
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: EdgeInsets.all(2.w),
                  child: IconButton(
                    // Edit icon in view mode, X icon in edit mode.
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
                  backgroundColor: Colors.deepPurple.withValues(alpha: 0.15),
                  child: Text(
                    student.initials,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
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
                student.fullName,
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Gap(0.5.h),
              Text(
                '${'Student'.tr()} - ${student.bootcampName}',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Colors.deepPurple,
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
