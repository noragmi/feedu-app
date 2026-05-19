import 'package:feedu/core/common/entities/active_student_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';

abstract class PostGradeFirstScreenRepositoryDomain {
  Future<Result<List<ActiveStudentEntity>, Failure>> getEnrolledStudents();
}
