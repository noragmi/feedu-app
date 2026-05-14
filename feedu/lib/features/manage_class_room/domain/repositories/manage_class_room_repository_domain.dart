import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/manage_class_room/domain/entities/manage_class_room_entity.dart';

abstract class ManageClassRoomRepositoryDomain {
    Future<Result<ManageClassRoomEntity, Failure>> getManageClassRoom();
}
