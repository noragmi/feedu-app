// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instructor_navigation_screen_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NavigationScreenModel _$NavigationScreenModelFromJson(
  Map<String, dynamic> json,
) => _NavigationScreenModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$NavigationScreenModelToJson(
  _NavigationScreenModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
