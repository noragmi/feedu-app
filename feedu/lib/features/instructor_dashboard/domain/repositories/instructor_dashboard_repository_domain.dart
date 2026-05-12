import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard/domain/entities/instructor_dashboard_entity.dart';

abstract class InstructorDashboardRepositoryDomain {
    Future<Result<InstructorDashboardEntity, Failure>> getInstructorDashboard();
}
