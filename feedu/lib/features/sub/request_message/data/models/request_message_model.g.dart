// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RequestMessageModel _$RequestMessageModelFromJson(Map<String, dynamic> json) =>
    _RequestMessageModel(
      studentId: json['student_id'] as String,
      bootcampId: json['bootcamp_id'] as String,
      student: StudentInfoModel.fromJson(
        json['students'] as Map<String, dynamic>,
      ),
      bootcamp: BootcampInfoModel.fromJson(
        json['bootcamps'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$RequestMessageModelToJson(
  _RequestMessageModel instance,
) => <String, dynamic>{
  'student_id': instance.studentId,
  'bootcamp_id': instance.bootcampId,
  'students': instance.student,
  'bootcamps': instance.bootcamp,
};
