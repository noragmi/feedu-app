import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/task_details/sub/submit_task/domain/entities/submit_task_entity.dart';

abstract class SubmitTaskRepositoryDomain {
    Future<Result<SubmitTaskEntity, Failure>> getSubmitTask();
}
