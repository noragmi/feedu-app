import 'package:feedu/core/common/entities/submission_entity.dart';
import 'package:feedu/core/common/models/submission_model.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_second_screen/data/datasources/post_grade_second_screen_remote_data_source.dart';
import 'package:feedu/features/post_grade_second_screen/domain/repositories/post_grade_second_screen_repository_domain.dart';

@LazySingleton(as: PostGradeSecondScreenRepositoryDomain)
class PostGradeSecondScreenRepositoryData
    implements PostGradeSecondScreenRepositoryDomain {
  final BasePostGradeSecondScreenRemoteDataSource remoteDataSource;

  PostGradeSecondScreenRepositoryData(this.remoteDataSource);

  @override
  Future<Result<List<SubmissionEntity>, Failure>> getSubmissionsForStudent({
    required String studentId,
  }) async {
    try {
      final response = await remoteDataSource.getSubmissionsForStudent(
        studentId: studentId,
      );
      return Success(response.map((model) => model.toEntity()).toList());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
