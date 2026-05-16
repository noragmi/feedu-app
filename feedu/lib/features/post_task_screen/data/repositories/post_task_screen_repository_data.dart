
import 'package:feedu/core/common/enums/task_category.dart';
import 'package:feedu/features/post_task_screen/data/models/task_model.dart';
import 'package:feedu/features/post_task_screen/domain/entities/post_task_screen_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_task_screen/data/datasources/post_task_screen_remote_data_source.dart';
import 'package:feedu/features/post_task_screen/domain/repositories/post_task_screen_repository_domain.dart';

@LazySingleton(as: PostTaskScreenRepositoryDomain)
class PostTaskScreenRepositoryData implements PostTaskScreenRepositoryDomain{
  final BasePostTaskScreenRemoteDataSource remoteDataSource;


  PostTaskScreenRepositoryData(this.remoteDataSource);

@override
Future<Result<TaskEntity, Failure>> postTask({
    required String title,
    required TaskCategory category,
    required String githubUrl,
    required DateTime deadline,
    String? description,
  }) async {

    try {
         final model = await remoteDataSource.postTask(
        title: title,
        category: category.name,
        githubUrl: githubUrl,
        deadline: deadline,
        description: description,
      );
      return Success(model.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
