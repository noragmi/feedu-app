// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'latest_tasks_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LatestTasksModel _$LatestTasksModelFromJson(Map<String, dynamic> json) =>
    _LatestTasksModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$LatestTasksModelToJson(_LatestTasksModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
