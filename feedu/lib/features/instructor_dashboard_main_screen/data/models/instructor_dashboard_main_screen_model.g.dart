// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instructor_dashboard_main_screen_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InstructorDashboardMainScreenModel
_$InstructorDashboardMainScreenModelFromJson(Map<String, dynamic> json) =>
    _InstructorDashboardMainScreenModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$InstructorDashboardMainScreenModelToJson(
  _InstructorDashboardMainScreenModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
