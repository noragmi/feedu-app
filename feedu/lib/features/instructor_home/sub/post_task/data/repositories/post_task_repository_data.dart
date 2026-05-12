
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/sub/post_task/domain/entities/post_task_entity.dart';

import 'package:feedu/features/instructor_home/sub/post_task/data/datasources/post_task_remote_data_source.dart';
import 'package:feedu/features/instructor_home/sub/post_task/data/models/post_task_model.dart';
import 'package:feedu/features/instructor_home/sub/post_task/domain/repositories/post_task_repository_domain.dart';

@LazySingleton(as: PostTaskRepositoryDomain)
class PostTaskRepositoryData implements PostTaskRepositoryDomain{
  final BasePostTaskRemoteDataSource remoteDataSource;


  PostTaskRepositoryData(this.remoteDataSource);

@override
  Future<Result<PostTaskEntity, Failure>> getPostTask() async {
    try {
      final response = await remoteDataSource.getPostTask();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
