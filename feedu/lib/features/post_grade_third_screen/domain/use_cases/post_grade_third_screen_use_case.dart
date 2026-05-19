import 'package:feedu/core/common/entities/grade_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_third_screen/domain/repositories/post_grade_third_screen_repository_domain.dart';

@lazySingleton
class PostGradeThirdScreenUseCase {
  final PostGradeThirdScreenRepositoryDomain _repositoryData;

  PostGradeThirdScreenUseCase(this._repositoryData);

  Future<Result<GradeEntity, Failure>> submitGrade({
    required String taskId,
    required String studentId,
    required int gradeTask,
    required String statusGrade,
    String? feedback,
  }) async {
    return _repositoryData.submitGrade(
      taskId: taskId,
      studentId: studentId,
      gradeTask: gradeTask,
      statusGrade: statusGrade,
      feedback: feedback,
    );
  }

  Future<Result<GradeEntity, Failure>> updateGrade({
    required String gradeId,
    required int gradeTask,
    required String statusGrade,
    String? feedback,
  }) async {
    return _repositoryData.updateGrade(
      gradeId: gradeId,
      gradeTask: gradeTask,
      statusGrade: statusGrade,
      feedback: feedback,
    );
  }
}
