import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/task_details/domain/entities/task_details_entity.dart';
import 'package:feedu/features/task_details/domain/repositories/task_details_repository_domain.dart';


@lazySingleton
class TaskDetailsUseCase {
  final TaskDetailsRepositoryDomain _repositoryData;

  TaskDetailsUseCase(this._repositoryData);

   Future<Result<TaskDetailsEntity, Failure>> getTaskDetails() async {
    return _repositoryData.getTaskDetails();
  }
}
