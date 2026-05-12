import 'package:feedu/features/instructor_settings/domain/entities/instructor_settings_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'instructor_settings_model.freezed.dart';
part 'instructor_settings_model.g.dart';

@freezed
abstract class InstructorSettingsModel with _$InstructorSettingsModel {
  const factory InstructorSettingsModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _InstructorSettingsModel;

  factory InstructorSettingsModel.fromJson(Map<String, Object?> json) => _$InstructorSettingsModelFromJson(json);
}



extension InstructorSettingsModelMapper on InstructorSettingsModel {
  InstructorSettingsEntity toEntity() {
    return InstructorSettingsEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
