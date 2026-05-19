import 'package:feedu/core/common/entities/grade_entity.dart';
import 'package:feedu/core/common/models/grade_model.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_third_screen/data/datasources/post_grade_third_screen_remote_data_source.dart';
import 'package:feedu/features/post_grade_third_screen/domain/repositories/post_grade_third_screen_repository_domain.dart';

@LazySingleton(as: PostGradeThirdScreenRepositoryDomain)
class PostGradeThirdScreenRepositoryData
    implements PostGradeThirdScreenRepositoryDomain {
  final BasePostGradeThirdScreenRemoteDataSource remoteDataSource;

  PostGradeThirdScreenRepositoryData(this.remoteDataSource);

  @override
  Future<Result<GradeEntity, Failure>> submitGrade({
    required String taskId,
    required String studentId,
    required int gradeTask,
    required String statusGrade,
    String? feedback,
  }) async {
    try {
      final response = await remoteDataSource.submitGrade(
        taskId: taskId,
        studentId: studentId,
        gradeTask: gradeTask,
        statusGrade: statusGrade,
        feedback: feedback,
      );
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<GradeEntity, Failure>> updateGrade({
    required String gradeId,
    required int gradeTask,
    required String statusGrade,
    String? feedback,
  }) async {
    try {
      final response = await remoteDataSource.updateGrade(
        gradeId: gradeId,
        gradeTask: gradeTask,
        statusGrade: statusGrade,
        feedback: feedback,
      );
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
