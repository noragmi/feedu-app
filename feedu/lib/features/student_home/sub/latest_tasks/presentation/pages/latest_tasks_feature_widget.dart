import 'package:feedu/features/student_home/sub/latest_tasks/presentation/pages/tasks_section_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/student_home/sub/latest_tasks/presentation/cubit/latest_tasks_cubit.dart';

class LatestTasksFeatureWidget extends StatelessWidget {
  const LatestTasksFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LatestTasksCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<LatestTasksCubit>();
          return TasksSectionWidget();
        },
      ),
    );
  }
}
