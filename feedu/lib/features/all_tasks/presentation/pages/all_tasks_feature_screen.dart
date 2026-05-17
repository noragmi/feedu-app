import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/all_tasks/presentation/cubit/all_tasks_cubit.dart';

class AllTasksFeatureScreen extends StatelessWidget {
  const AllTasksFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
      final _ = context.read<AllTasksCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('AllTasks Feature Screen')),
      body: Column(children: [
          
        ],
      ),
    );
  }
}
