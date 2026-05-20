import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_notifications/data/datasources/student_notifications_remote_data_source.dart';
import 'package:feedu/features/student_notifications/domain/entities/student_notifications_entity.dart';
import 'package:feedu/features/student_notifications/domain/repositories/student_notifications_repository_domain.dart';

@LazySingleton(as: StudentNotificationsRepositoryDomain)
class StudentNotificationsRepositoryData
    implements StudentNotificationsRepositoryDomain {
  final BaseStudentNotificationsRemoteDataSource _remoteDataSource;

  StudentNotificationsRepositoryData(this._remoteDataSource);

  @override
  Future<Result<List<StudentNotificationsEntity>, Failure>>
  getStudentNotifications() async {
    try {
      final models = await _remoteDataSource.getStudentNotifications();
      final entities = models.map((model) => model.toEntity()).toList();
      return Success(entities);
    } catch (e) {
      return Error(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<void, Failure>> markAsRead(String notificationId) async {
    try {
      await _remoteDataSource.markAsRead(notificationId);
      return const Success(null);
    } catch (e) {
      return Error(ServerFailure(e.toString()));
    }
  }
}
