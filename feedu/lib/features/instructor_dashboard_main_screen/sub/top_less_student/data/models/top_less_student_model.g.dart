// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'top_less_student_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TopLessStudentModel _$TopLessStudentModelFromJson(Map<String, dynamic> json) =>
    _TopLessStudentModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      grade: (json['grade'] as num).toInt(),
      status: json['status'] as String,
    );

Map<String, dynamic> _$TopLessStudentModelToJson(
  _TopLessStudentModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'grade': instance.grade,
  'status': instance.status,
};
