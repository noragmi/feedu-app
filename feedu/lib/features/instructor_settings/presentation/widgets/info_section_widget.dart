import 'package:feedu/core/constants/app_colors.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

/// Displays the instructor's email and join date.
/// Data is received from parent via [instructor].
class InfoSectionWidget extends StatelessWidget {
  final InstructorEntity instructor;

  const InfoSectionWidget({super.key, required this.instructor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        children: [
          // Email row
          _InfoRow(label: 'Email', value: instructor.email),
          Divider(color: Colors.grey.shade300),
          // Join date row (e.g. "Jan 18, 2020")
          _InfoRow(label: 'Created at', value: instructor.memberSinceFormatted),
        ],
      ),
    );
  }
}

/// A single row showing a label on the left and a value on the right.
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
