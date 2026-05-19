import 'package:feedu/core/common/widgets/icon_container_widget.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/features/instructor_home/presentation/widgets/quick_actions_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/instructor_home/sub/post_task/presentation/cubit/post_task_cubit.dart';
import 'package:go_router/go_router.dart';

class PostTaskFeatureWidget extends StatelessWidget {
  const PostTaskFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostTaskCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<PostTaskCubit>();
          return InkWell(
            onTap: () => context.push(Routes.postTaskScreen),
            child: QuickActionsCardWidget(
              title: 'Post Task',
              subTitle: 'Add assignment',
              iconWidget: IconContainerWidget(
                backgroundColor: 'DCD9FF',
                iconColor: '5538EE',
                icon: Icons.assignment_add,
              ),
            ),
          );
        },
      ),
    );
  }
}
