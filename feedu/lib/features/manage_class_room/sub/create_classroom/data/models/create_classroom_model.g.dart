// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_classroom_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateClassroomModel _$CreateClassroomModelFromJson(
  Map<String, dynamic> json,
) => _CreateClassroomModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$CreateClassroomModelToJson(
  _CreateClassroomModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
