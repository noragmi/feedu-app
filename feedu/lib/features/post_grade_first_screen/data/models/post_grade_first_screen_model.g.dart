// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_grade_first_screen_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostGradeFirstScreenModel _$PostGradeFirstScreenModelFromJson(
  Map<String, dynamic> json,
) => _PostGradeFirstScreenModel(
  id: (json['id'] as num).toInt(),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
);

Map<String, dynamic> _$PostGradeFirstScreenModelToJson(
  _PostGradeFirstScreenModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
};
