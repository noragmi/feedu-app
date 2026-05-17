import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';

abstract class SubmitTaskRepositoryDomain {
  Future<Result<void, Failure>> markAsAccepted(String taskId);
  Future<Result<void, Failure>> submitRepoUrl({
    required String taskId,
    required String repoUrl,
  });
}
