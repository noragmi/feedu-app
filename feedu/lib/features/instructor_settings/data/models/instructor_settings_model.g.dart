// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instructor_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InstructorSettingsModel _$InstructorSettingsModelFromJson(
  Map<String, dynamic> json,
) => _InstructorSettingsModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$InstructorSettingsModelToJson(
  _InstructorSettingsModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
