import 'package:feedu/features/instructor_notifications/domain/entities/instructor_notifications_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'instructor_notifications_model.freezed.dart';
part 'instructor_notifications_model.g.dart';

@freezed
abstract class InstructorNotificationsModel with _$InstructorNotificationsModel {
  const factory InstructorNotificationsModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _InstructorNotificationsModel;

  factory InstructorNotificationsModel.fromJson(Map<String, Object?> json) => _$InstructorNotificationsModelFromJson(json);
}



extension InstructorNotificationsModelMapper on InstructorNotificationsModel {
  InstructorNotificationsEntity toEntity() {
    return InstructorNotificationsEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
