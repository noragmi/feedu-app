import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/core/constants/app_colors.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class InfoSectionWidget extends StatelessWidget {
  final InstructorEntity instructor;
  final bool isEditing;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;

  const InfoSectionWidget({
    super.key,
    required this.instructor,
    required this.isEditing,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
  });

  @override
  Widget build(BuildContext context) {
    final dividerColor = Theme.of(context).dividerColor;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        children: [
          // First & Last Name — visible only in edit mode.
          if (isEditing) ...[
            _InfoRow(
              label: 'First_name'.tr(),
              value: instructor.firstName,
              isEditing: isEditing,
              controller: firstNameController,
            ),
            Divider(color: dividerColor),
            _InfoRow(
              label: 'Last_name'.tr(),
              value: instructor.lastName,
              isEditing: isEditing,
              controller: lastNameController,
            ),
            Divider(color: dividerColor),
          ],
          // Email — always visible, editable in edit mode.
          _InfoRow(
            label: 'Email_Label'.tr(),
            value: instructor.email,
            isEditing: isEditing,
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          Divider(color: dividerColor),
          // Created_at — always read-only.
          _InfoRow(
            label: 'Created_at'.tr(),
            value: instructor.memberSinceFormatted,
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
    ).textTheme.bodyMedium!.copyWith(color: AppColors.primary);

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
