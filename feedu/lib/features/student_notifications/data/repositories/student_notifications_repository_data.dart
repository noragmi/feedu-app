
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_notifications/domain/entities/student_notifications_entity.dart';

import 'package:feedu/features/student_notifications/data/datasources/student_notifications_remote_data_source.dart';
import 'package:feedu/features/student_notifications/data/models/student_notifications_model.dart';
import 'package:feedu/features/student_notifications/domain/repositories/student_notifications_repository_domain.dart';

@LazySingleton(as: StudentNotificationsRepositoryDomain)
class StudentNotificationsRepositoryData implements StudentNotificationsRepositoryDomain{
  final BaseStudentNotificationsRemoteDataSource remoteDataSource;


  StudentNotificationsRepositoryData(this.remoteDataSource);

@override
  Future<Result<StudentNotificationsEntity, Failure>> getStudentNotifications() async {
    try {
      final response = await remoteDataSource.getStudentNotifications();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
