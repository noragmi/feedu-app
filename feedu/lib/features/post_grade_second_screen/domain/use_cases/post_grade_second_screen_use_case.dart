import 'package:feedu/core/common/entities/submission_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_second_screen/domain/repositories/post_grade_second_screen_repository_domain.dart';

@lazySingleton
class PostGradeSecondScreenUseCase {
  final PostGradeSecondScreenRepositoryDomain _repositoryData;

  PostGradeSecondScreenUseCase(this._repositoryData);

  Future<Result<List<SubmissionEntity>, Failure>> getSubmissionsForStudent({
    required String studentId,
  }) async {
    return _repositoryData.getSubmissionsForStudent(studentId: studentId);
  }
}
