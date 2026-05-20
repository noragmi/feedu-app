// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_tasks_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AllTasksModel _$AllTasksModelFromJson(Map<String, dynamic> json) =>
    _AllTasksModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$AllTasksModelToJson(_AllTasksModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
