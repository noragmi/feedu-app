// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentSettingsModel _$StudentSettingsModelFromJson(
  Map<String, dynamic> json,
) => _StudentSettingsModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$StudentSettingsModelToJson(
  _StudentSettingsModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
