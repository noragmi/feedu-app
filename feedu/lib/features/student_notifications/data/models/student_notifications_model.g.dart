// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_notifications_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentNotificationsModel _$StudentNotificationsModelFromJson(
  Map<String, dynamic> json,
) => _StudentNotificationsModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$StudentNotificationsModelToJson(
  _StudentNotificationsModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
