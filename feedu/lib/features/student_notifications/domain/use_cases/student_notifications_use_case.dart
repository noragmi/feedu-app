import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_notifications/domain/entities/student_notifications_entity.dart';
import 'package:feedu/features/student_notifications/domain/repositories/student_notifications_repository_domain.dart';


@lazySingleton
class StudentNotificationsUseCase {
  final StudentNotificationsRepositoryDomain _repositoryData;

  StudentNotificationsUseCase(this._repositoryData);

   Future<Result<StudentNotificationsEntity, Failure>> getStudentNotifications() async {
    return _repositoryData.getStudentNotifications();
  }
}
