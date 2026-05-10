// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instructor_home_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InstructorHomeModel _$InstructorHomeModelFromJson(Map<String, dynamic> json) =>
    _InstructorHomeModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$InstructorHomeModelToJson(
  _InstructorHomeModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
