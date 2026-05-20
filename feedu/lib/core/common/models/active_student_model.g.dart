// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_student_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActiveStudentModel _$ActiveStudentModelFromJson(Map<String, dynamic> json) =>
    _ActiveStudentModel(
      id: json['id'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      email: json['email'] as String?,
      github: json['github'] as String?,
    );

Map<String, dynamic> _$ActiveStudentModelToJson(_ActiveStudentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'github': instance.github,
    };
