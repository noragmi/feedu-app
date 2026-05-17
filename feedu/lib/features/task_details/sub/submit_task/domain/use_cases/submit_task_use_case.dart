import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/task_details/sub/submit_task/domain/entities/submit_task_entity.dart';
import 'package:feedu/features/task_details/sub/submit_task/domain/repositories/submit_task_repository_domain.dart';


@lazySingleton
class SubmitTaskUseCase {
  final SubmitTaskRepositoryDomain _repositoryData;

  SubmitTaskUseCase(this._repositoryData);

   Future<Result<SubmitTaskEntity, Failure>> getSubmitTask() async {
    return _repositoryData.getSubmitTask();
  }
}
