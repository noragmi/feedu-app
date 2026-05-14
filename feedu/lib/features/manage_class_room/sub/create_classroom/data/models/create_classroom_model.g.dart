// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_classroom_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateClassroomModel _$CreateClassroomModelFromJson(
  Map<String, dynamic> json,
) => _CreateClassroomModel(
  name: json['name'] as String,
  description: json['description'] as String,
  startDate: DateTime.parse(json['start_date'] as String),
  endDate: DateTime.parse(json['end_date'] as String),
);

Map<String, dynamic> _$CreateClassroomModelToJson(
  _CreateClassroomModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'description': instance.description,
  'start_date': instance.startDate.toIso8601String(),
  'end_date': instance.endDate.toIso8601String(),
};
