import 'package:flutter/material.dart';
import 'package:feedu/core/constants/app_colors.dart';
import 'package:gap/gap.dart';

class InfoSectionWidget extends StatelessWidget {
  const InfoSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _InfoRow(label: 'Email', value: 'fahadalazmi@tuwaiq.edu.sa'),
          const Divider(),
          _InfoRow(label: 'Created at', value: 'Jan 18, 2020'),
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
      padding: const EdgeInsets.symmetric(vertical: 8),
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
