
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_notifications/domain/entities/instructor_notifications_entity.dart';

import 'package:feedu/features/instructor_notifications/data/datasources/instructor_notifications_remote_data_source.dart';
import 'package:feedu/features/instructor_notifications/data/models/instructor_notifications_model.dart';
import 'package:feedu/features/instructor_notifications/domain/repositories/instructor_notifications_repository_domain.dart';

@LazySingleton(as: InstructorNotificationsRepositoryDomain)
class InstructorNotificationsRepositoryData implements InstructorNotificationsRepositoryDomain{
  final BaseInstructorNotificationsRemoteDataSource remoteDataSource;


  InstructorNotificationsRepositoryData(this.remoteDataSource);

@override
  Future<Result<InstructorNotificationsEntity, Failure>> getInstructorNotifications() async {
    try {
      final response = await remoteDataSource.getInstructorNotifications();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
