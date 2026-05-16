import 'package:feedu/core/common/enums/task_category.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_task_screen/domain/entities/post_task_screen_entity.dart';
import 'package:feedu/features/post_task_screen/domain/repositories/post_task_screen_repository_domain.dart';

@lazySingleton
class PostTaskScreenUseCase {
  final PostTaskScreenRepositoryDomain _repositoryData;

  PostTaskScreenUseCase(this._repositoryData);

  Future<Result<TaskEntity, Failure>> postTask({
    required String title,
    required TaskCategory category,
    required String githubUrl,
    required DateTime deadline,
    String? description,
  }) {
    return _repositoryData.postTask(
      title: title,
      category: category,
      githubUrl: githubUrl,
      deadline: deadline,
      description: description,
    );
  }
}
