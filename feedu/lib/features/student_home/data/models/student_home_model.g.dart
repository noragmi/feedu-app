// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_home_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentHomeModel _$StudentHomeModelFromJson(Map<String, dynamic> json) =>
    _StudentHomeModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$StudentHomeModelToJson(_StudentHomeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
