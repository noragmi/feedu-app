import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:feedu/core/services/task_details_service.dart';
import 'package:feedu/features/task_details/presentation/widgets/info_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';

class TaskDetailsInfoSectionWidget extends StatelessWidget {
  const TaskDetailsInfoSectionWidget({super.key, required this.task});
  final TaskEntity task;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InfoRowWidget(icon: Icons.category, label: task.category.name),
        Gap(0.5.sizeSH()),
        InfoRowWidget(
          icon: Icons.event,
          label: 'Due: ${TaskDetailsService.formatDate(task.deadline)}',
        ),
      ],
    );
  }
}
