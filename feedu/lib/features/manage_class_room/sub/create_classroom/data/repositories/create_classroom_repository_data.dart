
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/entities/create_classroom_entity.dart';

import 'package:feedu/features/manage_class_room/sub/create_classroom/data/datasources/create_classroom_remote_data_source.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/data/models/create_classroom_model.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/repositories/create_classroom_repository_domain.dart';

@LazySingleton(as: CreateClassroomRepositoryDomain)
class CreateClassroomRepositoryData implements CreateClassroomRepositoryDomain{
  final BaseCreateClassroomRemoteDataSource remoteDataSource;


  CreateClassroomRepositoryData(this.remoteDataSource);

@override
  Future<Result<CreateClassroomEntity, Failure>> getCreateClassroom() async {
    try {
      final response = await remoteDataSource.getCreateClassroom();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
