import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/entities/grade_student_entity.dart';

abstract class GradeStudentRepositoryDomain {
    Future<Result<GradeStudentEntity, Failure>> getGradeStudent();
}
