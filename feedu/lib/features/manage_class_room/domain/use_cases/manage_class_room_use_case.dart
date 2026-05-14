import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/manage_class_room/domain/entities/manage_class_room_entity.dart';
import 'package:feedu/features/manage_class_room/domain/repositories/manage_class_room_repository_domain.dart';


@lazySingleton
class ManageClassRoomUseCase {
  final ManageClassRoomRepositoryDomain _repositoryData;

  ManageClassRoomUseCase(this._repositoryData);

   Future<Result<ManageClassRoomEntity, Failure>> getManageClassRoom() async {
    return _repositoryData.getManageClassRoom();
  }
}
