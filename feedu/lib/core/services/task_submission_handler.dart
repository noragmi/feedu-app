import 'package:feedu/features/task_details/sub/submit_task/presentation/cubit/submit_task_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class TaskSubmissionHandler {
  TaskSubmissionHandler._();
  static Future<void> confirmAndSubmitTask({
    required BuildContext context,
    required GlobalKey<FormState> formKey,
    required String taskId,
    required String repoUrl,
  }) async {
    if (!formKey.currentState!.validate()) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Are you sure?'),
        content: Text(
          'You can only submit this task once. '
          'Make sure your repo link is correct before continuing.',
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(false),
            child: Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => context.pop(true),
            child: Text('Yes, submit'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    if (!context.mounted) return;
    context.read<SubmitTaskCubit>().submitRepoUrl(
      taskId: taskId,
      repoUrl: repoUrl,
    );
  }
}
