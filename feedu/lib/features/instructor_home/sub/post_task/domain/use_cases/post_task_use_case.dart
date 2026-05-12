import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/sub/post_task/domain/entities/post_task_entity.dart';
import 'package:feedu/features/instructor_home/sub/post_task/domain/repositories/post_task_repository_domain.dart';


@lazySingleton
class PostTaskUseCase {
  final PostTaskRepositoryDomain _repositoryData;

  PostTaskUseCase(this._repositoryData);

   Future<Result<PostTaskEntity, Failure>> getPostTask() async {
    return _repositoryData.getPostTask();
  }
}
