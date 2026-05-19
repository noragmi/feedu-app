import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_dashboard/domain/entities/student_dashboard_entity.dart';

abstract class StudentDashboardRepositoryDomain {
    Future<Result<StudentDashboardEntity, Failure>> getStudentDashboard();
}
