import 'package:feedu/core/constants/app_colors.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/core/widgets/loading_widget.dart';
import 'package:feedu/features/student_home/sub/latest_tasks/presentation/pages/task_tile_widget.dart';
import 'package:feedu/features/student_home/sub/latest_tasks/presentation/cubit/latest_tasks_cubit.dart';
import 'package:feedu/features/student_home/sub/latest_tasks/presentation/cubit/latest_tasks_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';

class TasksSectionWidget extends StatelessWidget {
  const TasksSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Tasks 📋', style: Theme.of(context).textTheme.titleLarge),
            TextButton(
              onPressed: () => context.push(Routes.allTasks),
              child: Text(
                'show all',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.copyWith(color: Colors.blue),
              ),
            ),
          ],
        ),
        Gap(1.5.h),
        BlocBuilder<LatestTasksCubit, LatestTasksState>(
          builder: (context, state) {
            switch (state) {
              case LatestTasksLoadingState _:
                return LoadingWidget();
              case LatestTasksErrorState _:
                return Text(
                  state.message,
                  style: TextStyle(color: AppColors.error),
                );

              case LatestTasksLoadedState _:
                if (state.tasks.isEmpty) {
                  return Center(child: Text('No tasks yet 📭'));
                }
                return Column(
                  spacing: 8,
                  children: state.tasks
                      .map((task) => TaskTileWidget(task: task))
                      .toList(),
                );
              default:
                return SizedBox.shrink();
            }
          },
        ),

        Gap(1.h),
      ],
    );
  }
}
