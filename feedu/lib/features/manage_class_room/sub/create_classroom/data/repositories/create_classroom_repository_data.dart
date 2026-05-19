import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/entities/create_classroom_entity.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/data/datasources/create_classroom_remote_data_source.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/data/models/create_classroom_model.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/repositories/create_classroom_repository_domain.dart';

@LazySingleton(as: CreateClassroomRepositoryDomain)
class CreateClassroomRepositoryData implements CreateClassroomRepositoryDomain {
  final BaseCreateClassroomRemoteDataSource remoteDataSource;

  CreateClassroomRepositoryData(this.remoteDataSource);

  @override
  Future<Result<void, Failure>> createClassroom(
    CreateClassroomEntity entity,
  ) async {
    try {
      final model = CreateClassroomModel(
        name: entity.name,
        description: entity.description,
        startDate: entity.startDate,
        endDate: entity.endDate,
      );
      await remoteDataSource.createClassroom(model);
      return const Success(null);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
