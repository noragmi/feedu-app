// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgetpassword_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ForgetpasswordModel _$ForgetpasswordModelFromJson(Map<String, dynamic> json) =>
    _ForgetpasswordModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$ForgetpasswordModelToJson(
  _ForgetpasswordModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
