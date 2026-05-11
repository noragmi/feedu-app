import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_first_screen/domain/entities/post_grade_first_screen_entity.dart';
import 'package:feedu/features/post_grade_first_screen/domain/repositories/post_grade_first_screen_repository_domain.dart';


@lazySingleton
class PostGradeFirstScreenUseCase {
  final PostGradeFirstScreenRepositoryDomain _repositoryData;

  PostGradeFirstScreenUseCase(this._repositoryData);

   Future<Result<PostGradeFirstScreenEntity, Failure>> getPostGradeFirstScreen() async {
    return _repositoryData.getPostGradeFirstScreen();
  }
}
