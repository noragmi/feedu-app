
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_home/domain/entities/student_home_entity.dart';

import 'package:feedu/features/student_home/data/datasources/student_home_remote_data_source.dart';
import 'package:feedu/features/student_home/data/models/student_home_model.dart';
import 'package:feedu/features/student_home/domain/repositories/student_home_repository_domain.dart';

@LazySingleton(as: StudentHomeRepositoryDomain)
class StudentHomeRepositoryData implements StudentHomeRepositoryDomain{
  final BaseStudentHomeRemoteDataSource remoteDataSource;


  StudentHomeRepositoryData(this.remoteDataSource);

@override
  Future<Result<StudentHomeEntity, Failure>> getStudentHome() async {
    try {
      final response = await remoteDataSource.getStudentHome();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
