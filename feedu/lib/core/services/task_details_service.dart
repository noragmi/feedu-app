import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/common/enums/submission_status.dart';
import 'package:feedu/core/extensions/context_extensions.dart';
import 'package:feedu/features/task_details/presentation/cubit/task_details_cubit.dart';
import 'package:feedu/features/task_details/sub/submit_task/presentation/cubit/submit_task_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class TaskDetailsService {
  TaskDetailsService._();

  static bool canSubmit(TaskEntity task) {
    return !task.isDeadLinePassed &&
        task.displayStatus != SubmissionStatus.submitted;
  }

  static String formatDate(DateTime date) {
    // Convert 24h → 12h format
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;

    // Determine AM or PM
    final period = date.hour >= 12 ? 'PM' : 'AM';

    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year} — '
        '${hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')} $period';
  }

  static Future<void> openInvitation(
    BuildContext context,
    TaskEntity task,
  ) async {
    await context.read<SubmitTaskCubit>().markAsAccepted(task.id!);

    final uri = Uri.tryParse(task.githubUrl);
    if (uri == null) return;

    final success = await launchUrl(uri, mode: LaunchMode.externalApplication);

    if (!context.mounted) return;

    context.read<TaskDetailsCubit>().getTaskDetailsMethod(taskId: task.id!);

    if (!success) {
      context.showSnackBar("Could not open link", isError: true);
    }
  }
}
