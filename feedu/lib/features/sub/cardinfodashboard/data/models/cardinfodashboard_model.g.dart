// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cardinfodashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardinfodashboardModel _$CardinfodashboardModelFromJson(
  Map<String, dynamic> json,
) => _CardinfodashboardModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$CardinfodashboardModelToJson(
  _CardinfodashboardModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
