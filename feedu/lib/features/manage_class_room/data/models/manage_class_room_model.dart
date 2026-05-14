import 'package:feedu/features/manage_class_room/domain/entities/manage_class_room_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'manage_class_room_model.freezed.dart';
part 'manage_class_room_model.g.dart';

@freezed
abstract class ManageClassRoomModel with _$ManageClassRoomModel {
  const factory ManageClassRoomModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _ManageClassRoomModel;

  factory ManageClassRoomModel.fromJson(Map<String, Object?> json) => _$ManageClassRoomModelFromJson(json);
}



extension ManageClassRoomModelMapper on ManageClassRoomModel {
  ManageClassRoomEntity toEntity() {
    return ManageClassRoomEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
