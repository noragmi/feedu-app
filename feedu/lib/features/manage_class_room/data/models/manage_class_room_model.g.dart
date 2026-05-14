// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manage_class_room_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ManageClassRoomModel _$ManageClassRoomModelFromJson(
  Map<String, dynamic> json,
) => _ManageClassRoomModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$ManageClassRoomModelToJson(
  _ManageClassRoomModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
