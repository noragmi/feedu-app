// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grade_student_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GradeStudentModel _$GradeStudentModelFromJson(Map<String, dynamic> json) =>
    _GradeStudentModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$GradeStudentModelToJson(_GradeStudentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
