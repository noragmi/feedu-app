import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/use_cases/top_less_student_use_case.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/presentation/cubit/top_less_student_state.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/use_cases/top_less_student_use_case.dart';
import 'top_less_student_state.dart';

class TopLessStudentCubit extends Cubit<TopLessStudentState> {
  final TopLessStudentUseCase _topLessStudentUseCase;

  TopLessStudentCubit(this._topLessStudentUseCase)
      : super(TopLessStudentInitialState());

  Future<void> getTopStudentMethod({
    required String bootcampId,
  }) async {
    emit(TopLessStudentLoadingState());

    final result = await _topLessStudentUseCase.getTopStudent(
      bootcampId: bootcampId,
    );

    result.when(
      (students) {
        if (students.isEmpty) {
          emit(const TopLessStudentEmptyState());
        } else {
          emit(
            TopLessStudentSuccessState(
              students: students,
              isTop: true,
            ),
          );
        }
      },
      (error) {
        emit(
          TopLessStudentErrorState(
            message: error.message,
          ),
        );
      },
    );
  }

  Future<void> getLessStudentMethod({
    required String bootcampId,
  }) async {
    emit(TopLessStudentLoadingState());

    final result = await _topLessStudentUseCase.getLessStudent(
      bootcampId: bootcampId,
    );

    result.when(
      (students) {
        if (students.isEmpty) {
          emit(const TopLessStudentEmptyState());
        } else {
          emit(
            TopLessStudentSuccessState(
              students: students,
              isTop: false,
            ),
          );
        }
      },
      (error) {
        emit(
          TopLessStudentErrorState(
            message: error.message,
          ),
        );
      },
    );
  }
}
/*
class TopLessStudentCubit extends Cubit<TopLessStudentState> {
  final TopLessStudentUseCase _topLessStudentUseCase;

  TopLessStudentCubit(this._topLessStudentUseCase) : super(TopLessStudentInitialState());

  Future<void> getTopLessStudentMethod() async {
    final result = await _topLessStudentUseCase.getTopLessStudent();
    result.when(
      (success) {
        //here is when success result
      },
      (whenError) {
       //here is when error result
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
*/