
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/domain/entities/instructor_dashboard_main_screen_entity.dart';

import 'package:feedu/features/instructor_dashboard_main_screen/data/datasources/instructor_dashboard_main_screen_remote_data_source.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/data/models/instructor_dashboard_main_screen_model.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/domain/repositories/instructor_dashboard_main_screen_repository_domain.dart';

@LazySingleton(as: InstructorDashboardMainScreenRepositoryDomain)
class InstructorDashboardMainScreenRepositoryData implements InstructorDashboardMainScreenRepositoryDomain{
  final BaseInstructorDashboardMainScreenRemoteDataSource remoteDataSource;


  InstructorDashboardMainScreenRepositoryData(this.remoteDataSource);

@override
  Future<Result<InstructorDashboardMainScreenEntity, Failure>> getInstructorDashboardMainScreen() async {
    try {
      final response = await remoteDataSource.getInstructorDashboardMainScreen();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
