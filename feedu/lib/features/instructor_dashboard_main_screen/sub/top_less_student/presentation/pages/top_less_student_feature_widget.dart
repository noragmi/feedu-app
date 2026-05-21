import 'package:feedu/core/widgets/loading_widget.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/presentation/pages/top_less_student_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/presentation/cubit/top_less_student_cubit.dart';
import '../cubit/top_less_student_state.dart';

class TopLessStudentFeatureWidget extends StatelessWidget {
  const TopLessStudentFeatureWidget({
    super.key,
    required this.bootcampId,
    this.isTop = true,
  });

  final String bootcampId;
  final bool isTop;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = TopLessStudentCubit(GetIt.I.get());

        if (isTop) {
          cubit.getTopStudentMethod(bootcampId: bootcampId);
        } else {
          cubit.getLessStudentMethod(bootcampId: bootcampId);
        }

        return cubit;
      },
      child: BlocBuilder<TopLessStudentCubit, TopLessStudentState>(
        builder: (context, state) {
          if (state is TopLessStudentLoadingState) {
            return const Center(
              child: LoadingWidget(),
            );
          }

          if (state is TopLessStudentEmptyState) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Text(state.message),
            );
          }

          if (state is TopLessStudentErrorState) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Text(state.message),
            );
          }

          if (state is TopLessStudentSuccessState) {
            return TopLessStudentCard(
              students: state.students,
              isTop: state.isTop,
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
