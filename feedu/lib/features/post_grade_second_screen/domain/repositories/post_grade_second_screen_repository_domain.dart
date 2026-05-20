import 'package:feedu/core/common/entities/submission_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';

abstract class PostGradeSecondScreenRepositoryDomain {
  Future<Result<List<SubmissionEntity>, Failure>> getSubmissionsForStudent({
    required String studentId,
  });
}
