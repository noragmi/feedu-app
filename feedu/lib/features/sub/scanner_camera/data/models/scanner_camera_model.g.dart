// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scanner_camera_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScannerCameraModel _$ScannerCameraModelFromJson(Map<String, dynamic> json) =>
    _ScannerCameraModel(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );

Map<String, dynamic> _$ScannerCameraModelToJson(_ScannerCameraModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
    };
