import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_notifications/data/datasources/instructor_notifications_remote_data_source.dart';
import 'package:feedu/features/instructor_notifications/domain/entities/instructor_notifications_entity.dart';
import 'package:feedu/features/instructor_notifications/domain/repositories/instructor_notifications_repository_domain.dart';

@LazySingleton(as: InstructorNotificationsRepositoryDomain)
class InstructorNotificationsRepositoryData
    implements InstructorNotificationsRepositoryDomain {
  final BaseInstructorNotificationsRemoteDataSource _remoteDataSource;

  InstructorNotificationsRepositoryData(this._remoteDataSource);

  @override
  Future<Result<List<InstructorNotificationsEntity>, Failure>>
  getInstructorNotifications() async {
    try {
      final models = await _remoteDataSource.getInstructorNotifications();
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
