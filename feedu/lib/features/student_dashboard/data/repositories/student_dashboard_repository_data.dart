
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_dashboard/domain/entities/student_dashboard_entity.dart';

import 'package:feedu/features/student_dashboard/data/datasources/student_dashboard_remote_data_source.dart';
import 'package:feedu/features/student_dashboard/data/models/student_dashboard_model.dart';
import 'package:feedu/features/student_dashboard/domain/repositories/student_dashboard_repository_domain.dart';

@LazySingleton(as: StudentDashboardRepositoryDomain)
class StudentDashboardRepositoryData implements StudentDashboardRepositoryDomain{
  final BaseStudentDashboardRemoteDataSource remoteDataSource;


  StudentDashboardRepositoryData(this.remoteDataSource);

@override
  Future<Result<StudentDashboardEntity, Failure>> getStudentDashboard() async {
    try {
      final response = await remoteDataSource.getStudentDashboard();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
