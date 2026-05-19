import 'package:feedu/core/common/entities/active_student_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_first_screen/domain/repositories/post_grade_first_screen_repository_domain.dart';


@lazySingleton
class PostGradeFirstScreenUseCase {
  final PostGradeFirstScreenRepositoryDomain _repositoryData;

  PostGradeFirstScreenUseCase(this._repositoryData);

   Future<Result<List<ActiveStudentEntity>, Failure>> getEnrolledStudents() async {
    return _repositoryData.getEnrolledStudents();
  }
}
