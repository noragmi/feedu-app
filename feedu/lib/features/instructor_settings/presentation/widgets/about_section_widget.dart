import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

// About section: app version + about link.
class AboutSectionWidget extends StatelessWidget {
  const AboutSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 'About' translated.
          Text('About'.tr(), style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 1.h),

          // Version row.
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Version'.tr(),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Text(
                'v1.0.0-beta',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          Divider(color: Theme.of(context).dividerColor),

          // About FeedU row.
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'About_FeedU'.tr(),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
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
