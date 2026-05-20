import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';

abstract class TaskDetailsRepositoryDomain {
  Future<Result<TaskEntity, Failure>> getTaskDetails({required String taskId});
}
