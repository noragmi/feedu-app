import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_notifications/domain/entities/instructor_notifications_entity.dart';
import 'package:feedu/features/instructor_notifications/domain/repositories/instructor_notifications_repository_domain.dart';


@lazySingleton
class InstructorNotificationsUseCase {
  final InstructorNotificationsRepositoryDomain _repositoryData;

  InstructorNotificationsUseCase(this._repositoryData);

   Future<Result<InstructorNotificationsEntity, Failure>> getInstructorNotifications() async {
    return _repositoryData.getInstructorNotifications();
  }
}
