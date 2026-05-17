import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/all_tasks/domain/entities/all_tasks_entity.dart';

abstract class AllTasksRepositoryDomain {
    Future<Result<AllTasksEntity, Failure>> getAllTasks();
}
