import 'package:flutter/material.dart';
import 'package:feedu/core/constants/app_colors.dart';
import 'package:sizer/sizer.dart';

class AboutSectionWidget extends StatelessWidget {
  const AboutSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('About', style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 1.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Version', style: Theme.of(context).textTheme.bodyLarge),
              Text(
                'v1.0.0-beta',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          Divider(color: Colors.grey.shade300),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('About FeedU', style: Theme.of(context).textTheme.bodyLarge),
              Icon(
                Icons.chevron_right,
                color: AppColors.textSecondary,
                size: 5.w,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
