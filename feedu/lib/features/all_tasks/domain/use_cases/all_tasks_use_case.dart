import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/all_tasks/domain/entities/all_tasks_entity.dart';
import 'package:feedu/features/all_tasks/domain/repositories/all_tasks_repository_domain.dart';


@lazySingleton
class AllTasksUseCase {
  final AllTasksRepositoryDomain _repositoryData;

  AllTasksUseCase(this._repositoryData);

   Future<Result<AllTasksEntity, Failure>> getAllTasks() async {
    return _repositoryData.getAllTasks();
  }
}
