import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_third_screen/domain/entities/post_grade_third_screen_entity.dart';

abstract class PostGradeThirdScreenRepositoryDomain {
    Future<Result<PostGradeThirdScreenEntity, Failure>> getPostGradeThirdScreen();
}
