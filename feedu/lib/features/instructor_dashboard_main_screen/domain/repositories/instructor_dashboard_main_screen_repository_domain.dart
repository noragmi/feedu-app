import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/domain/entities/instructor_dashboard_main_screen_entity.dart';

abstract class InstructorDashboardMainScreenRepositoryDomain {
    Future<Result<InstructorDashboardMainScreenEntity, Failure>> getInstructorDashboardMainScreen();
}
