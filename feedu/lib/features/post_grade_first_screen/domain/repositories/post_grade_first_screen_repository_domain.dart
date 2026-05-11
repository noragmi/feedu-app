import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_first_screen/domain/entities/post_grade_first_screen_entity.dart';

abstract class PostGradeFirstScreenRepositoryDomain {
    Future<Result<PostGradeFirstScreenEntity, Failure>> getPostGradeFirstScreen();
}
