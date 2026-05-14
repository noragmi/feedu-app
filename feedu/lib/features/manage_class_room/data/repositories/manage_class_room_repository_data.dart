
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/manage_class_room/domain/entities/manage_class_room_entity.dart';

import 'package:feedu/features/manage_class_room/data/datasources/manage_class_room_remote_data_source.dart';
import 'package:feedu/features/manage_class_room/data/models/manage_class_room_model.dart';
import 'package:feedu/features/manage_class_room/domain/repositories/manage_class_room_repository_domain.dart';

@LazySingleton(as: ManageClassRoomRepositoryDomain)
class ManageClassRoomRepositoryData implements ManageClassRoomRepositoryDomain{
  final BaseManageClassRoomRemoteDataSource remoteDataSource;


  ManageClassRoomRepositoryData(this.remoteDataSource);

@override
  Future<Result<ManageClassRoomEntity, Failure>> getManageClassRoom() async {
    try {
      final response = await remoteDataSource.getManageClassRoom();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
