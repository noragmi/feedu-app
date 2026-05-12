// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'all_student_performance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AllStudentPerformanceModel _$AllStudentPerformanceModelFromJson(
  Map<String, dynamic> json,
) => _AllStudentPerformanceModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$AllStudentPerformanceModelToJson(
  _AllStudentPerformanceModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
