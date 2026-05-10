// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostTaskModel _$PostTaskModelFromJson(Map<String, dynamic> json) =>
    _PostTaskModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$PostTaskModelToJson(_PostTaskModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
