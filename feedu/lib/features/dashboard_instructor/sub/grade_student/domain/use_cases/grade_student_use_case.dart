import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/entities/grade_student_entity.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/repositories/grade_student_repository_domain.dart';


@lazySingleton
class GradeStudentUseCase {
  final GradeStudentRepositoryDomain _repositoryData;

  GradeStudentUseCase(this._repositoryData);

   Future<Result<GradeStudentEntity, Failure>> getGradeStudent() async {
    return _repositoryData.getGradeStudent();
  }
}
