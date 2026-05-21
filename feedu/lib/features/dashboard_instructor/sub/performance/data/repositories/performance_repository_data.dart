
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/entities/performance_entity.dart';

import 'package:feedu/features/dashboard_instructor/sub/performance/data/datasources/performance_remote_data_source.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/repositories/performance_repository_domain.dart';
import 'package:feedu/core/common/entities/student_dashboard_entity.dart';

@LazySingleton(as: PerformanceRepositoryDomain)
class PerformanceRepositoryData implements PerformanceRepositoryDomain {
  final BasePerformanceRemoteDataSource remoteDataSource;

  PerformanceRepositoryData(this.remoteDataSource);

  @override
  Future<Result<List<PerformanceEntity>, Failure>> getPerformance({
    required String bootcampId,
  }) async {
    try {
      final rows = await remoteDataSource.getPerformance(
        bootcampId: bootcampId,
      );

      return Success(_buildPerformance(rows));
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  List<PerformanceEntity> _buildPerformance(
    List<StudentDashboardInstructorEntity> rows,
  ) {
    final Map<String, List<StudentDashboardInstructorEntity>> grouped = {};

    for (final row in rows) {
      grouped.putIfAbsent(row.studentId, () => []);
      grouped[row.studentId]!.add(row);
    }

    final students = grouped.values.map((studentRows) {
      final firstRow = studentRows.first;

      final grades = studentRows
          .where((row) => row.gradeTask != null)
          .map((row) => row.gradeTask!)
          .toList();

      final totalGrade = grades.fold<num>(
        0,
        (sum, grade) => sum + grade,
      );

      final averageGrade = grades.isEmpty ? 0.0 : totalGrade / grades.length;

      return PerformanceEntity(
        studentId: firstRow.studentId,
        firstName: firstRow.firstName,
        lastName: firstRow.lastName,
        email: firstRow.email,
        totalGrade: totalGrade,
        gradedTasksCount: grades.length,
        averageGrade: averageGrade,
      );
    }).toList();

    students.sort((a, b) => b.totalGrade.compareTo(a.totalGrade));

    return students;
  }
}