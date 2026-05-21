import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/use_cases/performance_use_case.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/cubit/performance_state.dart';

class PerformanceCubit extends Cubit<PerformanceState> {
  final PerformanceUseCase _performanceUseCase;

  PerformanceCubit(this._performanceUseCase)
      : super(PerformanceInitialState());

  Future<void> getPerformanceMethod({
    required String bootcampId,
  }) async {
    emit(PerformanceLoadingState());

    final result = await _performanceUseCase.getPerformance(
      bootcampId: bootcampId,
    );

    result.when(
      (students) {
        final filteredStudents = students
            .where((student) => student.gradedTasksCount > 0)
            .toList();

        if (filteredStudents.isEmpty) {
          emit(const PerformanceEmptyState());
          return;
        }

        final totalGrades = filteredStudents.fold<num>(
          0,
          (sum, student) => sum + student.totalGrade,
        );

        final averageGrade = filteredStudents.fold<double>(
              0,
              (sum, student) => sum + student.averageGrade,
            ) /
            filteredStudents.length;

        final highestGrade = filteredStudents
            .map((student) => student.totalGrade)
            .reduce((a, b) => a > b ? a : b);

        final lowestGrade = filteredStudents
            .map((student) => student.totalGrade)
            .reduce((a, b) => a < b ? a : b);

        emit(
          PerformanceSuccessState(
            students: filteredStudents,
            totalGrades: totalGrades,
            studentsCount: filteredStudents.length,
            averageGrade: averageGrade,
            highestGrade: highestGrade,
            lowestGrade: lowestGrade,
          ),
        );
      },
      (error) {
        emit(PerformanceErrorState(message: error.message));
      },
    );
  }
}