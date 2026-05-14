
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_settings/domain/entities/student_settings_entity.dart';

import 'package:feedu/features/student_settings/data/datasources/student_settings_remote_data_source.dart';
import 'package:feedu/features/student_settings/data/models/student_settings_model.dart';
import 'package:feedu/features/student_settings/domain/repositories/student_settings_repository_domain.dart';

@LazySingleton(as: StudentSettingsRepositoryDomain)
class StudentSettingsRepositoryData implements StudentSettingsRepositoryDomain{
  final BaseStudentSettingsRemoteDataSource remoteDataSource;


  StudentSettingsRepositoryData(this.remoteDataSource);

@override
  Future<Result<StudentSettingsEntity, Failure>> getStudentSettings() async {
    try {
      final response = await remoteDataSource.getStudentSettings();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
