import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/presentation/cubit/grade_student_cubit.dart';


class GradeStudentFeatureWidget extends StatelessWidget {
  const GradeStudentFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GradeStudentCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<GradeStudentCubit>();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              
              ],
            );
        },
      ),
    );
  }
}
