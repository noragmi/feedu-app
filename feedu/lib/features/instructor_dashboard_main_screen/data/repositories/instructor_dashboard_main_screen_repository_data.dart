
import 'package:feedu/core/common/entities/student_dashboard_entity.dart';
import 'package:feedu/core/common/models/student_dashboard_model/student_dashboard_model.dart';
import 'package:feedu/core/services/student-dashboard_service.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/domain/entities/instructor_dashboard_main_screen_entity.dart';

import 'package:feedu/features/instructor_dashboard_main_screen/data/datasources/instructor_dashboard_main_screen_remote_data_source.dart';
 import 'package:feedu/features/instructor_dashboard_main_screen/domain/repositories/instructor_dashboard_main_screen_repository_domain.dart';

@LazySingleton(as: InstructorDashboardMainScreenRepositoryDomain)
class InstructorDashboardMainScreenRepositoryData implements InstructorDashboardMainScreenRepositoryDomain{
  final BaseInstructorDashboardMainScreenRemoteDataSource remoteDataSource;
 final StudentDashboardService dashboardService;

  InstructorDashboardMainScreenRepositoryData(this.remoteDataSource, {required this.dashboardService});

@override
  Future<Result<List<StudentDashboardInstructorEntity>, Failure>> getInstructorDashboardMainScreen() async {
    try {
          if (dashboardService.hasData) {
    //  return dashboardService.students;
    }
    final models = await remoteDataSource.getInstructorDashboardMainScreen();
    final entities = models.map((e) => e.toEntity()).toList();

    dashboardService.setStudents(entities);

    //return entities;
      return Success(entities);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
