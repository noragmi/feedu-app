import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_notifications/domain/entities/student_notifications_entity.dart';

abstract class StudentNotificationsRepositoryDomain {
  Future<Result<List<StudentNotificationsEntity>, Failure>>
  getStudentNotifications();

  Future<Result<void, Failure>> markAsRead(String notificationId);
}
