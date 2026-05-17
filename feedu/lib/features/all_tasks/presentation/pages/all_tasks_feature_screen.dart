import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/core/constants/app_colors.dart';
import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:feedu/core/widgets/loading_widget.dart';
import 'package:feedu/features/all_tasks/presentation/cubit/all_tasks_state.dart';
import 'package:feedu/features/student_home/sub/latest_tasks/presentation/pages/task_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/all_tasks/presentation/cubit/all_tasks_cubit.dart';
import 'package:gap/gap.dart';

class AllTasksFeatureScreen extends StatelessWidget {
  const AllTasksFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AllTasksCubit>();

    return Scaffold(
      appBar: CustomAppBarWidget(
        isStudent: true,
        canNavigateBack: true,
        content: Text('All Tasks 📋', style: TextStyle(color: Colors.white)),
      ),
      body: RefreshIndicator.adaptive(
        onRefresh: () => cubit.getAllTasksMethod(),
        child: BlocBuilder<AllTasksCubit, AllTasksState>(
          builder: (context, state) {
            switch (state) {
              case AllTasksLoadingState _:
                return LoadingWidget();
              case AllTasksErrorState _:
                return Text(
                  state.message,
                  style: TextStyle(color: AppColors.error),
                );
              case AllTasksLoadedState _:
                return ListView.separated(
                  separatorBuilder: (context, index) => Gap(1.sizeSH()),
                  padding: .all(3.sizeSW()),
                  physics: AlwaysScrollableScrollPhysics(),
                  itemCount: state.tasks.length,
                  itemBuilder: (context, index) =>
                      TaskTileWidget(task: state.tasks[index]),
                );
              default:
                return SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
