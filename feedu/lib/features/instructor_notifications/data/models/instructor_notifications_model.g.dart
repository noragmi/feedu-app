// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instructor_notifications_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InstructorNotificationsModel _$InstructorNotificationsModelFromJson(
  Map<String, dynamic> json,
) => _InstructorNotificationsModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$InstructorNotificationsModelToJson(
  _InstructorNotificationsModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
