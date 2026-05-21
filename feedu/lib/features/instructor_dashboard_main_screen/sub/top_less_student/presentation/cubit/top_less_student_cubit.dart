import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/entities/student_rank_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/use_cases/top_less_student_use_case.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/presentation/cubit/top_less_student_state.dart';

import 'package:feedu/core/common/entities/student_dashboard_entity.dart';

class TopLessStudentCubit extends Cubit<TopLessStudentState> {
  final TopLessStudentUseCase _topLessStudentUseCase;

  TopLessStudentCubit(this._topLessStudentUseCase)
      : super(TopLessStudentInitialState());

  Future<void> getTopStudentMethod({
    required String bootcampId,
  }) async {
    await _getStudents(
      bootcampId: bootcampId,
      isTop: true,
    );
  }

  Future<void> getLessStudentMethod({
    required String bootcampId,
  }) async {
    await _getStudents(
      bootcampId: bootcampId,
      isTop: false,
    );
  }

  Future<void> _getStudents({
    required String bootcampId,
    required bool isTop,
  }) async {
     if (isClosed) return;
    emit(TopLessStudentLoadingState());

    final result = await _topLessStudentUseCase.getStudents(
      bootcampId: bootcampId,
    );

    result.when(
      (students) {
        if (students.isEmpty) {
           if (isClosed) return;

          emit(
            const TopLessStudentEmptyState(
              message: 'No students found yet',
            ),
          );
          return;
        }

        final rankedStudents = _buildRankedStudents(
          students: students,
          isTop: isTop,
        );

        if (rankedStudents.isEmpty) {
           if (isClosed) return;
          emit(
            TopLessStudentEmptyState(
              message: isTop
                  ? 'No graded students found yet'
                  : 'No bottom students found yet',
            ),
          );
          return;
        }
 if (isClosed) return;
        emit(
          TopLessStudentSuccessState(
            students: rankedStudents,
            isTop: isTop,
          ),
        );
      },
      (error) {
         if (isClosed) return;
        emit(TopLessStudentErrorState(message: error.message));
      },
    );
  }

  List<StudentRankItem> _buildRankedStudents({
    required List<StudentDashboardInstructorEntity> students,
    required bool isTop,
  }) {
    final Map<String, List<StudentDashboardInstructorEntity>> grouped = {};

    for (final student in students) {
      grouped.putIfAbsent(student.studentId, () => []);
      grouped[student.studentId]!.add(student);
    }

    final rankedStudents = grouped.values
        .map((rows) => StudentRankItem.fromDashboardRows(rows))
        .where((student) => student.tasksCount > 0)
        .toList();

    if (rankedStudents.isEmpty) {
      return [];
    }

    rankedStudents.sort(
      (a, b) => b.averageGrade.compareTo(a.averageGrade),
    );

    if (isTop) {
      return rankedStudents.take(5).toList();
    }

    if (rankedStudents.length <= 5) {
      return [];
    }

    final topStudentIds = rankedStudents
        .take(5)
        .map((student) => student.studentId)
        .toSet();

    final bottomStudents = rankedStudents
        .where((student) => !topStudentIds.contains(student.studentId))
        .toList();

    bottomStudents.sort(
      (a, b) => a.averageGrade.compareTo(b.averageGrade),
    );

    return bottomStudents.take(5).toList();
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }

}
 