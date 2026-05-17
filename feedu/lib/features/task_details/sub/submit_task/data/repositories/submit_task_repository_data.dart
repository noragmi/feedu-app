import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/task_details/sub/submit_task/data/datasources/submit_task_remote_data_source.dart';
import 'package:feedu/features/task_details/sub/submit_task/domain/repositories/submit_task_repository_domain.dart';

@LazySingleton(as: SubmitTaskRepositoryDomain)
class SubmitTaskRepositoryData implements SubmitTaskRepositoryDomain {
  final BaseSubmitTaskRemoteDataSource remoteDataSource;

  SubmitTaskRepositoryData(this.remoteDataSource);

  @override
  Future<Result<void, Failure>> markAsAccepted(String taskId) async {
    try {
      await remoteDataSource.markAsAccepted(taskId);
      return Success(null);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<void, Failure>> submitRepoUrl({
    required String taskId,
    required String repoUrl,
  }) async {
    try {
      await remoteDataSource.submitRepoUrl(taskId: taskId, repoUrl: repoUrl);
      return Success(null);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
