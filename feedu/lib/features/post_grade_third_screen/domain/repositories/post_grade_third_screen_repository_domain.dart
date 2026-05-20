import 'package:feedu/core/common/entities/grade_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';

abstract class PostGradeThirdScreenRepositoryDomain {
  Future<Result<GradeEntity, Failure>> submitGrade({
    required String taskId,
    required String studentId,
    required int gradeTask,
    required String statusGrade,
    String? feedback,
  });

  Future<Result<GradeEntity, Failure>> updateGrade({
    required String gradeId,
    required int gradeTask,
    required String statusGrade,
    String? feedback,
  });
}
