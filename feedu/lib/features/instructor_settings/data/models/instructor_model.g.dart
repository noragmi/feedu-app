// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instructor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InstructorModel _$InstructorModelFromJson(Map<String, dynamic> json) =>
    _InstructorModel(
      id: json['id'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      email: json['email'] as String,
      bootcampName: json['bootcamp_name'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$InstructorModelToJson(_InstructorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'bootcamp_name': instance.bootcampName,
      'created_at': instance.createdAt.toIso8601String(),
    };
