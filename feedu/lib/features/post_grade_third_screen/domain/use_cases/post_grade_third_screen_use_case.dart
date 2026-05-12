import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_third_screen/domain/entities/post_grade_third_screen_entity.dart';
import 'package:feedu/features/post_grade_third_screen/domain/repositories/post_grade_third_screen_repository_domain.dart';


@lazySingleton
class PostGradeThirdScreenUseCase {
  final PostGradeThirdScreenRepositoryDomain _repositoryData;

  PostGradeThirdScreenUseCase(this._repositoryData);

   Future<Result<PostGradeThirdScreenEntity, Failure>> getPostGradeThirdScreen() async {
    return _repositoryData.getPostGradeThirdScreen();
  }
}
