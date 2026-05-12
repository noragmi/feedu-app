import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/presentation/cubit/skill_breakdown_cubit.dart';


class SkillBreakdownFeatureWidget extends StatelessWidget {
  const SkillBreakdownFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SkillBreakdownCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<SkillBreakdownCubit>();
          return Column(
            crossAxisAlignment:CrossAxisAlignment.center,
            
            children: [
            Text("this page for SkillBreakdownFeatureWidget")
              
              ],
            );
        },
      ),
    );
  }
}
