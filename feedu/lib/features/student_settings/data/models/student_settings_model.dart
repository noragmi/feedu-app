import 'package:feedu/features/student_settings/domain/entities/student_settings_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'student_settings_model.freezed.dart';
part 'student_settings_model.g.dart';

@freezed
abstract class StudentSettingsModel with _$StudentSettingsModel {
  const factory StudentSettingsModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _StudentSettingsModel;

  factory StudentSettingsModel.fromJson(Map<String, Object?> json) => _$StudentSettingsModelFromJson(json);
}



extension StudentSettingsModelMapper on StudentSettingsModel {
  StudentSettingsEntity toEntity() {
    return StudentSettingsEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
