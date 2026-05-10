import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_notifications/domain/entities/instructor_notifications_entity.dart';

abstract class InstructorNotificationsRepositoryDomain {
    Future<Result<InstructorNotificationsEntity, Failure>> getInstructorNotifications();
}
