import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_notifications/domain/entities/student_notifications_entity.dart';
import 'package:feedu/features/student_notifications/domain/repositories/student_notifications_repository_domain.dart';

@lazySingleton
class StudentNotificationsUseCase {
  final StudentNotificationsRepositoryDomain _repository;

  StudentNotificationsUseCase(this._repository);

  Future<Result<List<StudentNotificationsEntity>, Failure>>
  getStudentNotifications() {
    return _repository.getStudentNotifications();
  }

  Future<Result<void, Failure>> markAsRead(String notificationId) {
    return _repository.markAsRead(notificationId);
  }
}
