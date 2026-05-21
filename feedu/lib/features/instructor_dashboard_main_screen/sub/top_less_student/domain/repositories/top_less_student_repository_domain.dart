import 'package:feedu/core/common/entities/student_dashboard_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';

abstract class TopLessStudentRepositoryDomain {
  Future<Result<List<StudentDashboardInstructorEntity>, Failure>> getStudents({
    required String bootcampId,
  });
}

