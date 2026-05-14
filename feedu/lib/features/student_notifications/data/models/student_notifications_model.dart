import 'package:feedu/features/student_notifications/domain/entities/student_notifications_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'student_notifications_model.freezed.dart';
part 'student_notifications_model.g.dart';

@freezed
abstract class StudentNotificationsModel with _$StudentNotificationsModel {
  const factory StudentNotificationsModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _StudentNotificationsModel;

  factory StudentNotificationsModel.fromJson(Map<String, Object?> json) => _$StudentNotificationsModelFromJson(json);
}



extension StudentNotificationsModelMapper on StudentNotificationsModel {
  StudentNotificationsEntity toEntity() {
    return StudentNotificationsEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
