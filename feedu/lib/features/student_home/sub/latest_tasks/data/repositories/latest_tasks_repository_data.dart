import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/common/models/task_model.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_home/sub/latest_tasks/data/datasources/latest_tasks_remote_data_source.dart';
import 'package:feedu/features/student_home/sub/latest_tasks/domain/repositories/latest_tasks_repository_domain.dart';

@LazySingleton(as: LatestTasksRepositoryDomain)
class LatestTasksRepositoryData implements LatestTasksRepositoryDomain {
  final BaseLatestTasksRemoteDataSource remoteDataSource;

  LatestTasksRepositoryData(this.remoteDataSource);

  @override
  Future<Result<List<TaskEntity>, Failure>> getLatestTasks() async {
    try {
      final response = await remoteDataSource.getLatestTasks();
      return Success(response.map((model) => model.toEntity()).toList());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
