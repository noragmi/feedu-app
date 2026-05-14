import 'package:feedu/features/dashboard_instructor/sub/grade_student/presentation/cubit/grade_student_state.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/presentation/pages/grade_student_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/presentation/cubit/grade_student_cubit.dart';
class GradeStudentFeatureWidget extends StatelessWidget {
  const GradeStudentFeatureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GradeStudentCubit(GetIt.I.get())
            ..getGradeStudentMethod(),

      child: BlocBuilder<GradeStudentCubit, GradeStudentState>(
        builder: (context, state) {

          // success
          if (state is GradeStudentSuccessState) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                padding: const EdgeInsets.all(20),
              
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                ),
              
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: state.item.length,
              
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
              
                      child: GradeStudentItemWidget(
                        item: state.item[index],
                      ),
                    );
                  },
                ),
              ),
            );
          }

          // error
          if (state is GradeStudentErrorState) {
            return Center(
              child: Text(state.message),
            );
          }

          // loading
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}
/*
class GradeStudentFeatureWidget extends StatelessWidget {
  const GradeStudentFeatureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GradeStudentCubit(GetIt.I.get())
            ..getGradeStudentMethod(),

      child: BlocBuilder<GradeStudentCubit, GradeStudentState>(
        builder: (context, state) {

          if (state is GradeStudentSuccessState) {
            return Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),

              child: GradeStudentItemWidget(
                item: state.item[],
              ),
            );
          }

          if (state is GradeStudentErrorState) {
            return Center(
              child: Text(state.message),
            );
          }

          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}*/

/*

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
      BlocProvider(
      create: (context) =>
          GradeStudentCubit(GetIt.I.get())
            ..getGradeStudentMethod(),

      child: BlocBuilder<
          GradeStudentCubit,
          GradeStudentState>(
        builder: (context, state) {

          if (state is GradeStudentSuccessState) {

            return Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),

              child: GradeStudentItemWidget(
                item: state.item,
              ),
            );
          }

          if (state is GradeStudentErrorState) {
            return Text(state.message);
          }

          return const CircularProgressIndicator();
        },
      
    
          ))

              
              ],
            );
        },
      ),
    );
  }
}*/
