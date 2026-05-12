// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instructor_dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InstructorDashboardModel _$InstructorDashboardModelFromJson(
  Map<String, dynamic> json,
) => _InstructorDashboardModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$InstructorDashboardModelToJson(
  _InstructorDashboardModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
