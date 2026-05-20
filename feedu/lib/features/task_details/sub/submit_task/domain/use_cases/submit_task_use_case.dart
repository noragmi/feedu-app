import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/task_details/sub/submit_task/domain/repositories/submit_task_repository_domain.dart';

@lazySingleton
class SubmitTaskUseCase {
  final SubmitTaskRepositoryDomain _repositoryData;

  SubmitTaskUseCase(this._repositoryData);

  Future<Result<void, Failure>> markAsAccepted(String taskId) =>
      _repositoryData.markAsAccepted(taskId);

  Future<Result<void, Failure>> submitRepoUrl({
    required String taskId,
    required String repoUrl,
  }) => _repositoryData.submitRepoUrl(taskId: taskId, repoUrl: repoUrl);
}
