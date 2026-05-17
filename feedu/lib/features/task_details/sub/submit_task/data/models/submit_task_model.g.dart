// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubmitTaskModel _$SubmitTaskModelFromJson(Map<String, dynamic> json) =>
    _SubmitTaskModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$SubmitTaskModelToJson(_SubmitTaskModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
