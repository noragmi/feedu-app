import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/common/enums/submission_status.dart';
import 'package:feedu/core/common/widgets/message_box_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class TaskDetailsStatusMessageWidget extends StatelessWidget {
  const TaskDetailsStatusMessageWidget({super.key, required this.task});
  final TaskEntity task;
  @override
  Widget build(BuildContext context) {
    final status = task.displayStatus;
    if (task.isDeadLinePassed && status != SubmissionStatus.submitted) {
      return MessageBoxWidget(
        isError: true,
        message: 'Deadline passed. You can no longer submit.',
      );
    }

    if (status == SubmissionStatus.submitted) {
      return MessageBoxWidget(
        message: 'Submitted: ${task.submissionRepoUrl ?? ""}',
      );
    }

    return const SizedBox.shrink();
  }
}
