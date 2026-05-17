import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';

class TaskDetailsDescriptionWidget extends StatelessWidget {
  const TaskDetailsDescriptionWidget({super.key, required this.task});
  final TaskEntity task;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Description',
          style: Theme.of(
            context,
          ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
        ),
        Gap(1.sizeSH()),
        Text(task.description!, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}
