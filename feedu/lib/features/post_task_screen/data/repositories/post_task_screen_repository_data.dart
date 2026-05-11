
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_task_screen/domain/entities/post_task_screen_entity.dart';

import 'package:feedu/features/post_task_screen/data/datasources/post_task_screen_remote_data_source.dart';
import 'package:feedu/features/post_task_screen/data/models/post_task_screen_model.dart';
import 'package:feedu/features/post_task_screen/domain/repositories/post_task_screen_repository_domain.dart';

@LazySingleton(as: PostTaskScreenRepositoryDomain)
class PostTaskScreenRepositoryData implements PostTaskScreenRepositoryDomain{
  final BasePostTaskScreenRemoteDataSource remoteDataSource;


  PostTaskScreenRepositoryData(this.remoteDataSource);

@override
  Future<Result<PostTaskScreenEntity, Failure>> getPostTaskScreen() async {
    try {
      final response = await remoteDataSource.getPostTaskScreen();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
