// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentInfoModel _$StudentInfoModelFromJson(Map<String, dynamic> json) =>
    _StudentInfoModel(
      id: json['id'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      nationalId: json['national_id'] as String,
    );

Map<String, dynamic> _$StudentInfoModelToJson(_StudentInfoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'national_id': instance.nationalId,
    };
