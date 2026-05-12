import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/sub/post_task/domain/entities/post_task_entity.dart';

abstract class PostTaskRepositoryDomain {
    Future<Result<PostTaskEntity, Failure>> getPostTask();
}
