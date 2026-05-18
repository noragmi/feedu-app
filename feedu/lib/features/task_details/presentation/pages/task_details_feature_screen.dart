import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/core/constants/app_colors.dart';
import 'package:feedu/core/widgets/loading_widget.dart';
import 'package:feedu/features/task_details/presentation/cubit/task_details_state.dart';
import 'package:feedu/features/task_details/presentation/widgets/task_details_content_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/task_details/presentation/cubit/task_details_cubit.dart';

class TaskDetailsFeatureScreen extends StatelessWidget {
  const TaskDetailsFeatureScreen({super.key, required this.taskId});
  final String taskId;
  @override
  Widget build(BuildContext context) {
    final _ = context.read<TaskDetailsCubit>()
      ..getTaskDetailsMethod(taskId: taskId);

    return Scaffold(
      appBar: CustomAppBarWidget(
        isStudent: true,
        canNavigateBack: true,
        content: Text('Task Details', style: TextStyle(color: Colors.white)),
      ),
      body: BlocBuilder<TaskDetailsCubit, TaskDetailsState>(
        builder: (context, state) {
          switch (state) {
            case TaskDetailsScreenLoadingState _:
              return LoadingWidget();

            case TaskDetailsErrorState _:
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: AppColors.error),
                ),
              );
            case TaskDetailsScreenLoadedState _:
            return TaskDetailsContentWidget(task: state.task,);
            default:
              return SizedBox.shrink();
          }
        },
      ),
    );
  }
}
