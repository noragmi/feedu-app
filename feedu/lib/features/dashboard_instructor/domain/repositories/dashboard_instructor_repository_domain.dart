import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/domain/entities/dashboard_instructor_entity.dart';

abstract class DashboardInstructorRepositoryDomain {
    Future<Result<DashboardInstructorEntity, Failure>> getDashboardInstructor();
}
