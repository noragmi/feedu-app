
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/task_details/sub/submit_task/domain/entities/submit_task_entity.dart';

import 'package:feedu/features/task_details/sub/submit_task/data/datasources/submit_task_remote_data_source.dart';
import 'package:feedu/features/task_details/sub/submit_task/data/models/submit_task_model.dart';
import 'package:feedu/features/task_details/sub/submit_task/domain/repositories/submit_task_repository_domain.dart';

@LazySingleton(as: SubmitTaskRepositoryDomain)
class SubmitTaskRepositoryData implements SubmitTaskRepositoryDomain{
  final BaseSubmitTaskRemoteDataSource remoteDataSource;


  SubmitTaskRepositoryData(this.remoteDataSource);

@override
  Future<Result<SubmitTaskEntity, Failure>> getSubmitTask() async {
    try {
      final response = await remoteDataSource.getSubmitTask();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
