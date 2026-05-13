
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/domain/entities/dashboard_instructor_entity.dart';

import 'package:feedu/features/dashboard_instructor/data/datasources/dashboard_instructor_remote_data_source.dart';
import 'package:feedu/features/dashboard_instructor/data/models/dashboard_instructor_model.dart';
import 'package:feedu/features/dashboard_instructor/domain/repositories/dashboard_instructor_repository_domain.dart';

@LazySingleton(as: DashboardInstructorRepositoryDomain)
class DashboardInstructorRepositoryData implements DashboardInstructorRepositoryDomain{
  final BaseDashboardInstructorRemoteDataSource remoteDataSource;


  DashboardInstructorRepositoryData(this.remoteDataSource);

@override
  Future<Result<DashboardInstructorEntity, Failure>> getDashboardInstructor() async {
    try {
      final response = await remoteDataSource.getDashboardInstructor();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
