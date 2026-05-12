// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_grade_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostGradeModel _$PostGradeModelFromJson(Map<String, dynamic> json) =>
    _PostGradeModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$PostGradeModelToJson(_PostGradeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
