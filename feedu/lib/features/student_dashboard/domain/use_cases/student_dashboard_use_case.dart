import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_dashboard/domain/entities/student_dashboard_entity.dart';
import 'package:feedu/features/student_dashboard/domain/repositories/student_dashboard_repository_domain.dart';


@lazySingleton
class StudentDashboardUseCase {
  final StudentDashboardRepositoryDomain _repositoryData;

  StudentDashboardUseCase(this._repositoryData);

   Future<Result<StudentDashboardEntity, Failure>> getStudentDashboard() async {
    return _repositoryData.getStudentDashboard();
  }
}
