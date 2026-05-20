import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/common/enums/submission_status.dart';
import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:feedu/core/services/task_details_service.dart';
import 'package:feedu/features/task_details/presentation/cubit/task_details_cubit.dart';
import 'package:feedu/features/task_details/presentation/widgets/task_details_description_widget.dart';
import 'package:feedu/features/task_details/presentation/widgets/task_details_header_widget.dart';
import 'package:feedu/features/task_details/presentation/widgets/task_details_info_section_widget.dart';
import 'package:feedu/features/task_details/presentation/widgets/task_details_open_invitation_button_widget.dart';
import 'package:feedu/features/task_details/presentation/widgets/task_details_status_message_widget.dart';
import 'package:feedu/features/task_details/sub/submit_task/presentation/pages/submit_task_feature_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class TaskDetailsContentWidget extends StatelessWidget {
  const TaskDetailsContentWidget({super.key, required this.task});
  final TaskEntity task;
  @override
  Widget build(BuildContext context) {
    final canSubmit = TaskDetailsService.canSubmit(task);
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.sizeSW()),

      child: Column(
        crossAxisAlignment: .start,
        children: [
          TaskDetailsHeaderWidget(task: task),
          Gap(1.sizeSH()),

          TaskDetailsInfoSectionWidget(task: task),
          Gap(2.sizeSH()),

          if (task.description?.isNotEmpty ?? false)
            TaskDetailsDescriptionWidget(task: task),

          Gap(3.sizeSH()),

          TaskDetailsOpenInvitationButtonWidget(task: task),
          Gap(3.sizeSH()),

          if (canSubmit)
            SubmitTaskFeatureWidget(
              taskId: task.id!,
              onSubmittedSuccessfully: () => context
                  .read<TaskDetailsCubit>()
                  .getTaskDetailsMethod(taskId: task.id!),
            ),

          TaskDetailsStatusMessageWidget(task: task),
        ],
      ),
    );
  }
}
