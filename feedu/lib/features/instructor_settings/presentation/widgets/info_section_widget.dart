import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/core/constants/app_colors.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

// Shows instructor email + join date.
class InfoSectionWidget extends StatelessWidget {
  final InstructorEntity instructor;

  const InfoSectionWidget({super.key, required this.instructor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        children: [
          // Email row (label translated).
          _InfoRow(label: 'Email_Label'.tr(), value: instructor.email),
          Divider(color: Theme.of(context).dividerColor),
          // Join date row.
          _InfoRow(
            label: 'Created_at'.tr(),
            value: instructor.memberSinceFormatted,
          ),
        ],
      ),
    );
  }
}

// Single row: label on one side, value on the other.
class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}
