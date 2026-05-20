import 'package:feedu/core/common/enums/task_category.dart';
import 'package:feedu/core/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CategoryDropdownWidget extends StatelessWidget {
  const CategoryDropdownWidget({
    super.key,
    required this.value,
    required this.onChanged,
  });
  final TaskCategory? value;
  final ValueChanged<TaskCategory> onChanged;
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<TaskCategory>(
      initialValue: value,
      decoration: InputDecoration(border: OutlineInputBorder()),
      items: TaskCategory.values
          .map(
            (category) =>
                DropdownMenuItem(value: category, child: Text(category.name)),
          )
          .toList(),
      onChanged: (selected) {
        if (selected != null) onChanged(selected);
      },
      validator: (value) =>
          Validators.validateRequired(value?.name, fieldName: "Category"),
    );
  }
}
