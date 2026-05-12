import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/domain/entities/dashboard_instructor_entity.dart';
import 'package:feedu/features/dashboard_instructor/domain/repositories/dashboard_instructor_repository_domain.dart';


@lazySingleton
class DashboardInstructorUseCase {
  final DashboardInstructorRepositoryDomain _repositoryData;

  DashboardInstructorUseCase(this._repositoryData);

   Future<Result<DashboardInstructorEntity, Failure>> getDashboardInstructor() async {
    return _repositoryData.getDashboardInstructor();
  }
}
