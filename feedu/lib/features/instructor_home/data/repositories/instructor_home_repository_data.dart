
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/domain/entities/instructor_home_entity.dart';

import 'package:feedu/features/instructor_home/data/datasources/instructor_home_remote_data_source.dart';
import 'package:feedu/features/instructor_home/data/models/instructor_home_model.dart';
import 'package:feedu/features/instructor_home/domain/repositories/instructor_home_repository_domain.dart';

@LazySingleton(as: InstructorHomeRepositoryDomain)
class InstructorHomeRepositoryData implements InstructorHomeRepositoryDomain{
  final BaseInstructorHomeRemoteDataSource remoteDataSource;


  InstructorHomeRepositoryData(this.remoteDataSource);

@override
  Future<Result<InstructorHomeEntity, Failure>> getInstructorHome() async {
    try {
      final response = await remoteDataSource.getInstructorHome();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
