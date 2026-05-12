
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard/domain/entities/instructor_dashboard_entity.dart';

import 'package:feedu/features/instructor_dashboard/data/datasources/instructor_dashboard_remote_data_source.dart';
import 'package:feedu/features/instructor_dashboard/data/models/instructor_dashboard_model.dart';
import 'package:feedu/features/instructor_dashboard/domain/repositories/instructor_dashboard_repository_domain.dart';

@LazySingleton(as: InstructorDashboardRepositoryDomain)
class InstructorDashboardRepositoryData implements InstructorDashboardRepositoryDomain{
  final BaseInstructorDashboardRemoteDataSource remoteDataSource;


  InstructorDashboardRepositoryData(this.remoteDataSource);

@override
  Future<Result<InstructorDashboardEntity, Failure>> getInstructorDashboard() async {
    try {
      final response = await remoteDataSource.getInstructorDashboard();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
