import 'package:feedu/core/common/entities/student_dashboard_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/domain/repositories/instructor_dashboard_main_screen_repository_domain.dart';


@lazySingleton
class InstructorDashboardMainScreenUseCase {
  final InstructorDashboardMainScreenRepositoryDomain _repositoryData;

  InstructorDashboardMainScreenUseCase(this._repositoryData);
Future<Result<List<StudentDashboardInstructorEntity>, Failure>> getInstructorDashboardMainScreen() async {
    return _repositoryData.getInstructorDashboardMainScreen();
  }
}
