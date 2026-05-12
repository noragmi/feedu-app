// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skill_breakdown_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SkillBreakdownModel _$SkillBreakdownModelFromJson(Map<String, dynamic> json) =>
    _SkillBreakdownModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$SkillBreakdownModelToJson(
  _SkillBreakdownModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
