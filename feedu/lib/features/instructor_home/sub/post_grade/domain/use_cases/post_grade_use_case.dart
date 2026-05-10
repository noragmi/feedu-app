import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/sub/post_grade/domain/entities/post_grade_entity.dart';
import 'package:feedu/features/instructor_home/sub/post_grade/domain/repositories/post_grade_repository_domain.dart';


@lazySingleton
class PostGradeUseCase {
  final PostGradeRepositoryDomain _repositoryData;

  PostGradeUseCase(this._repositoryData);

   Future<Result<PostGradeEntity, Failure>> getPostGrade() async {
    return _repositoryData.getPostGrade();
  }
}
