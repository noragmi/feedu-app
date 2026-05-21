
import 'package:feedu/core/common/entities/student_dashboard_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/data/datasources/top_less_student_remote_data_source.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/repositories/top_less_student_repository_domain.dart';

@LazySingleton(as: TopLessStudentRepositoryDomain)
class TopLessStudentRepositoryData implements TopLessStudentRepositoryDomain {
  final BaseTopLessStudentRemoteDataSource remoteDataSource;

  TopLessStudentRepositoryData(this.remoteDataSource);

  @override
  Future<Result<List<StudentDashboardInstructorEntity>, Failure>> getStudents({
    required String bootcampId,
  }) async {
    try {
      final response = await remoteDataSource.getStudents(
        bootcampId: bootcampId,
      );

      return Success(response);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}

