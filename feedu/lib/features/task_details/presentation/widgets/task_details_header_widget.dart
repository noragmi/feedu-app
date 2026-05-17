import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/common/widgets/chip_widget.dart';
import 'package:feedu/core/services/category_color_service.dart';
import 'package:feedu/core/services/status_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class TaskDetailsHeaderWidget extends StatelessWidget {
  const TaskDetailsHeaderWidget({super.key, required this.task});
  final TaskEntity task;
  @override
  Widget build(BuildContext context) {
    final statusInfo = StatusService.getStatusInfo(task.displayStatus);
    final statusLabel = statusInfo.label;
    final statusColor = statusInfo.color;
    return Row(
      children: [
        Expanded(
          child: Text(
            task.title,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        ChipWidget(label: statusLabel, color: statusColor),
      ],
    );
  }
}
