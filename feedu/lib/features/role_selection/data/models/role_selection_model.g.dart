// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role_selection_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RoleSelectionModel _$RoleSelectionModelFromJson(Map<String, dynamic> json) =>
    _RoleSelectionModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$RoleSelectionModelToJson(_RoleSelectionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
