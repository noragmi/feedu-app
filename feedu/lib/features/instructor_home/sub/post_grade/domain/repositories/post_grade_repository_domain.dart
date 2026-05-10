import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/sub/post_grade/domain/entities/post_grade_entity.dart';

abstract class PostGradeRepositoryDomain {
    Future<Result<PostGradeEntity, Failure>> getPostGrade();
}
