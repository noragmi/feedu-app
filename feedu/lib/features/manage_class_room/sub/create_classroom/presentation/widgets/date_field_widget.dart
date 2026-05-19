import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DateFieldWidget extends StatelessWidget {
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;

  const DateFieldWidget({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    // Theme-aware colors.
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: value ?? DateTime.now(),
          firstDate: DateTime(2020),
          lastDate: DateTime(2030),
        );
        if (picked != null) {
          onChanged(picked);
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          // Theme-aware fill (darker than sheet for contrast).
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border.all(color: onSurface.withValues(alpha: 0.15)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today,
              size: 16,
              // Theme-aware icon color.
              color: onSurface.withValues(alpha: 0.6),
            ),
            const SizedBox(width: 8),
            Text(
              value != null
                  ? '${value!.day}/${value!.month}/${value!.year}'
                  : 'Pick'.tr(),
              style: TextStyle(
                // Theme-aware text color (stronger when value set, faded when placeholder).
                color: value != null
                    ? onSurface
                    : onSurface.withValues(alpha: 0.6),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
