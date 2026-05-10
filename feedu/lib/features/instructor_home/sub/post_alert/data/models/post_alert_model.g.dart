// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_alert_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostAlertModel _$PostAlertModelFromJson(Map<String, dynamic> json) =>
    _PostAlertModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$PostAlertModelToJson(_PostAlertModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
