
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/sub/manage_classroom/domain/entities/manage_classroom_entity.dart';

import 'package:feedu/features/instructor_home/sub/manage_classroom/data/datasources/manage_classroom_remote_data_source.dart';
import 'package:feedu/features/instructor_home/sub/manage_classroom/data/models/manage_classroom_model.dart';
import 'package:feedu/features/instructor_home/sub/manage_classroom/domain/repositories/manage_classroom_repository_domain.dart';

@LazySingleton(as: ManageClassroomRepositoryDomain)
class ManageClassroomRepositoryData implements ManageClassroomRepositoryDomain{
  final BaseManageClassroomRemoteDataSource remoteDataSource;


  ManageClassroomRepositoryData(this.remoteDataSource);

@override
  Future<Result<ManageClassroomEntity, Failure>> getManageClassroom() async {
    try {
      final response = await remoteDataSource.getManageClassroom();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
