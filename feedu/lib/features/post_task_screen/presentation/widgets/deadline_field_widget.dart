import 'package:date_time_picker_plus/date_time_picker_plus.dart';
import 'package:feedu/core/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class DeadlineFieldWidget extends StatelessWidget {
  const DeadlineFieldWidget({
    super.key,
    required this.selectedDate,
    required this.onPick,
  });
  final DateTime? selectedDate;
  final ValueChanged<DateTime> onPick;
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return DateTimePicker(
      type: DateTimePickerType.dateTimeSeparate,
      dateMask: 'd MMM, yyyy',
      initialValue: selectedDate?.toString() ?? '',
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      icon: const Icon(Icons.event, color: Color(0xFF1565C0)),
      dateLabelText: 'Date',
      timeLabelText: 'Time',
      selectableDayPredicate: (date) {
        return date.isAfter(now.subtract(const Duration(days: 1)));
      },
      onChanged: (val) {
        if (val.isEmpty) return;
        onPick(DateTime.parse(val));
      },
      validator: (value) =>
          Validators.validateRequired(value, fieldName: 'Deadline'),
    );
  }
}
