// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_task_screen_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostTaskScreenModel _$PostTaskScreenModelFromJson(Map<String, dynamic> json) =>
    _PostTaskScreenModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$PostTaskScreenModelToJson(
  _PostTaskScreenModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
