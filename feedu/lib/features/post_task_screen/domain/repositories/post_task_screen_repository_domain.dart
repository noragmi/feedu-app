import 'package:feedu/core/common/enums/task_category.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/core/common/entities/task_entity.dart';

abstract class PostTaskScreenRepositoryDomain {
    Future<Result<TaskEntity, Failure>> postTask({
    required String title,
    required TaskCategory category,
    required String githubUrl,
    required DateTime deadline,
    String? description,
  });
}
