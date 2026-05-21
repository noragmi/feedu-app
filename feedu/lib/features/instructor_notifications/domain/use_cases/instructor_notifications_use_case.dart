import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_notifications/domain/entities/instructor_notifications_entity.dart';
import 'package:feedu/features/instructor_notifications/domain/repositories/instructor_notifications_repository_domain.dart';

@lazySingleton
class InstructorNotificationsUseCase {
  final InstructorNotificationsRepositoryDomain _repository;

  InstructorNotificationsUseCase(this._repository);

  Future<Result<List<InstructorNotificationsEntity>, Failure>>
  getInstructorNotifications() {
    return _repository.getInstructorNotifications();
  }

  Future<Result<void, Failure>> markAsRead(String notificationId) {
    return _repository.markAsRead(notificationId);
  }
}
