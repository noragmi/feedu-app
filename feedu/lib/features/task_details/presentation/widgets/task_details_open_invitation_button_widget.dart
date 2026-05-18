import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/services/task_details_service.dart';
import 'package:feedu/features/task_details/sub/submit_task/presentation/cubit/submit_task_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class TaskDetailsOpenInvitationButtonWidget extends StatelessWidget {
  const TaskDetailsOpenInvitationButtonWidget({super.key, required this.task});
  final TaskEntity task;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SubmitTaskCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          return SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: task.isDeadLinePassed
                  ? null
                  : () => TaskDetailsService.openInvitation(context, task),
              icon: const Icon(Icons.open_in_new),
              label: const Text('Open Assignment Invitation'),
            ),
          );
        },
      ),
    );
  }
}
