import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_second_screen/domain/entities/post_grade_second_screen_entity.dart';
import 'package:feedu/features/post_grade_second_screen/domain/repositories/post_grade_second_screen_repository_domain.dart';


@lazySingleton
class PostGradeSecondScreenUseCase {
  final PostGradeSecondScreenRepositoryDomain _repositoryData;

  PostGradeSecondScreenUseCase(this._repositoryData);

   Future<Result<PostGradeSecondScreenEntity, Failure>> getPostGradeSecondScreen() async {
    return _repositoryData.getPostGradeSecondScreen();
  }
}
