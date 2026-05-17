import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/common/models/task_model.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/task_details/data/datasources/task_details_remote_data_source.dart';
import 'package:feedu/features/task_details/domain/repositories/task_details_repository_domain.dart';

@LazySingleton(as: TaskDetailsRepositoryDomain)
class TaskDetailsRepositoryData implements TaskDetailsRepositoryDomain {
  final BaseTaskDetailsRemoteDataSource remoteDataSource;

  TaskDetailsRepositoryData(this.remoteDataSource);

  @override
  Future<Result<TaskEntity, Failure>> getTaskDetails({
    required String taskId,
  }) async {
    try {
      final response = await remoteDataSource.getTaskDetails(taskId: taskId);
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
