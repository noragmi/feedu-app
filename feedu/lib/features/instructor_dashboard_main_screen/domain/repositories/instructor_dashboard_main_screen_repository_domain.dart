import 'package:feedu/core/common/entities/student_dashboard_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';

abstract class InstructorDashboardMainScreenRepositoryDomain {
  Future<Result<List<StudentDashboardInstructorEntity>, Failure>>  getInstructorDashboardMainScreen();
}
