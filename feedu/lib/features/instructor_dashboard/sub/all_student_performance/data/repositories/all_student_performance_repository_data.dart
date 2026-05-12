
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/domain/entities/all_student_performance_entity.dart';

import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/data/datasources/all_student_performance_remote_data_source.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/data/models/all_student_performance_model.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/domain/repositories/all_student_performance_repository_domain.dart';

@LazySingleton(as: AllStudentPerformanceRepositoryDomain)
class AllStudentPerformanceRepositoryData implements AllStudentPerformanceRepositoryDomain{
  final BaseAllStudentPerformanceRemoteDataSource remoteDataSource;


  AllStudentPerformanceRepositoryData(this.remoteDataSource);

@override
  Future<Result<AllStudentPerformanceEntity, Failure>> getAllStudentPerformance() async {
    try {
      final response = await remoteDataSource.getAllStudentPerformance();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
