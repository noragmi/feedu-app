import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/cubit/performance_cubit.dart';


class PerformanceFeatureWidget extends StatelessWidget {
  const PerformanceFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PerformanceCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<PerformanceCubit>();
          return Column(
   crossAxisAlignment:  CrossAxisAlignment.center,
            children: [
          Text("this for test the widget its work correctly 33333")
              ],
            );
        },
      ),
    );
  }
}
