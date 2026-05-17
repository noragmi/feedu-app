import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/task_details/presentation/cubit/task_details_cubit.dart';

class TaskDetailsFeatureScreen extends StatelessWidget {
  const TaskDetailsFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
      final _ = context.read<TaskDetailsCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('TaskDetails Feature Screen')),
      body: Column(children: [
          
        ],
      ),
    );
  }
}
