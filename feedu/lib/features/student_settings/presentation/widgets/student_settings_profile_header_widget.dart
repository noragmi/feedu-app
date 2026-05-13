import 'package:feedu/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

class StudentSettingsProfileHeaderWidget extends StatelessWidget {
  const StudentSettingsProfileHeaderWidget({super.key});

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
                    icon: const Icon(Icons.edit, color: Colors.white),
                    onPressed: () {},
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
                  backgroundColor: Colors.deepPurple.withAlpha(40),
                  child: Text(
                    'N',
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
                'Nora Alghamdi',
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Gap(0.5.h),
              Text(
                'Student - Flutter Bootcamp',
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
