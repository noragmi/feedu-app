// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manage_classroom_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ManageClassroomModel _$ManageClassroomModelFromJson(
  Map<String, dynamic> json,
) => _ManageClassroomModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$ManageClassroomModelToJson(
  _ManageClassroomModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
