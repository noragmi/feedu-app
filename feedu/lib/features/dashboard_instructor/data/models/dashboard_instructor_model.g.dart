// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_instructor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardInstructorModel _$DashboardInstructorModelFromJson(
  Map<String, dynamic> json,
) => _DashboardInstructorModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$DashboardInstructorModelToJson(
  _DashboardInstructorModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
