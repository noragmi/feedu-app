import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';

abstract class LatestTasksRepositoryDomain {
    Future<Result<List<TaskEntity>, Failure>> getLatestTasks();
}
