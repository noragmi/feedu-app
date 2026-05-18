import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/features/student_settings/domain/entities/student_entity.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class StudentSettingsInfoSectionWidget extends StatelessWidget {
  final StudentEntity student;
  final bool isEditing;
  final TextEditingController emailController;
  final TextEditingController githubController;

  const StudentSettingsInfoSectionWidget({
    super.key,
    required this.student,
    required this.isEditing,
    required this.emailController,
    required this.githubController,
  });

  @override
  Widget build(BuildContext context) {
    final dividerColor = Theme.of(context).dividerColor;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        children: [
          // Email — editable.
          _InfoRow(
            label: 'Email_Label'.tr(),
            value: student.email,
            isEditing: isEditing,
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          Divider(color: dividerColor),
          // GitHub — editable, may be null.
          _InfoRow(
            label: 'GitHub'.tr(),
            value: (student.github == null || student.github!.isEmpty)
                ? 'Not_Set'.tr()
                : student.github!,
            isEditing: isEditing,
            controller: githubController,
            keyboardType: TextInputType.url,
          ),
          Divider(color: dividerColor),
          // Created_at — always read-only.
          _InfoRow(
            label: 'Created_at'.tr(),
            value: student.memberSinceFormatted,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isEditing;
  final TextEditingController? controller;
  final TextInputType? keyboardType;

  const _InfoRow({
    required this.label,
    required this.value,
    this.isEditing = false,
    this.controller,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    final accentStyle = Theme.of(
      context,
    ).textTheme.bodyMedium!.copyWith(color: Colors.deepPurple);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 4.w),
              child: isEditing && controller != null
                  ? TextField(
                      controller: controller,
                      keyboardType: keyboardType,
                      textAlign: TextAlign.end,
                      style: accentStyle,
                      decoration: const InputDecoration(
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 6),
                        border: UnderlineInputBorder(),
                      ),
                    )
                  : Text(value, textAlign: TextAlign.end, style: accentStyle),
            ),
          ),
        ],
      ),
    );
  }
}
