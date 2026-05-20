import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_home/sub/latest_tasks/domain/repositories/latest_tasks_repository_domain.dart';


@lazySingleton
class LatestTasksUseCase {
  final LatestTasksRepositoryDomain _repositoryData;

  LatestTasksUseCase(this._repositoryData);

   Future<Result<List<TaskEntity>, Failure>> getLatestTasks() async {
    return _repositoryData.getLatestTasks();
  }
}
