import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard/domain/entities/instructor_dashboard_entity.dart';
import 'package:feedu/features/instructor_dashboard/domain/repositories/instructor_dashboard_repository_domain.dart';


@lazySingleton
class InstructorDashboardUseCase {
  final InstructorDashboardRepositoryDomain _repositoryData;

  InstructorDashboardUseCase(this._repositoryData);

   Future<Result<InstructorDashboardEntity, Failure>> getInstructorDashboard() async {
    return _repositoryData.getInstructorDashboard();
  }
}
