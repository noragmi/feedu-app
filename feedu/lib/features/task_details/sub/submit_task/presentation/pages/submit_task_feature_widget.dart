import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/task_details/sub/submit_task/presentation/cubit/submit_task_cubit.dart';


class SubmitTaskFeatureWidget extends StatelessWidget {
  const SubmitTaskFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SubmitTaskCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<SubmitTaskCubit>();
          return Column(children: [
              
              ],
            );
        },
      ),
    );
  }
}
