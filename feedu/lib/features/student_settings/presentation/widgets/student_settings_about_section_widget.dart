import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class StudentSettingsAboutSectionWidget extends StatelessWidget {
  const StudentSettingsAboutSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final dividerColor = Theme.of(context).dividerColor;
    final secondaryText = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.6);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('About'.tr(), style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 1.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Version'.tr(),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Text(
                'v1.0.0-beta',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.copyWith(color: secondaryText),
              ),
            ],
          ),
          Divider(color: dividerColor),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'About_FeedU'.tr(),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Icon(Icons.chevron_right, color: secondaryText, size: 5.w),
            ],
          ),
        ],
      ),
    );
  }
}
