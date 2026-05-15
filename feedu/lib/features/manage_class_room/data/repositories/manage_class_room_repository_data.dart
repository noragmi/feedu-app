import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/manage_class_room/data/datasources/manage_class_room_remote_data_source.dart';
import 'package:feedu/features/manage_class_room/data/models/classroom_model.dart';
import 'package:feedu/features/manage_class_room/domain/entities/classroom_entity.dart';
import 'package:feedu/features/manage_class_room/domain/repositories/classroom_repository.dart';

@LazySingleton(as: ClassroomRepository)
class ManageClassRoomRepositoryData implements ClassroomRepository {
  final BaseManageClassRoomRemoteDataSource remoteDataSource;

  ManageClassRoomRepositoryData(this.remoteDataSource);

  @override
  Future<Result<List<ClassroomEntity>, Failure>> getClassrooms() async {
    try {
      final response = await remoteDataSource.getClassrooms();
      final entities = response.map((model) => model.toEntity()).toList();
      return Success(entities);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<void, Failure>> deleteClassroom(String id) async {
    try {
      await remoteDataSource.deleteClassroom(id);
      return const Success(null);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Future<Result<void, Failure>> updateClassroom(ClassroomEntity entity) async {
    try {
      await remoteDataSource.updateClassroom(entity);
      return const Success(null);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
