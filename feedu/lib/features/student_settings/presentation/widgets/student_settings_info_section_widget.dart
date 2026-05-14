import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class StudentSettingsInfoSectionWidget extends StatelessWidget {
  const StudentSettingsInfoSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        children: [
          _InfoRow(label: 'Email', value: 'nora@gmail.com'),
          Divider(color: Colors.grey.shade300),
          _InfoRow(label: 'GitHub', value: 'github.com/noragmi'),
          Divider(color: Colors.grey.shade300),
          _InfoRow(label: 'Created at', value: 'Jan 15, 2026'),
        ],
      ),
    );
  }
}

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
            ).textTheme.bodyMedium!.copyWith(color: Colors.deepPurple),
          ),
        ],
      ),
    );
  }
}
