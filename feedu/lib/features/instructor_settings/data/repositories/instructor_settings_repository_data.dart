
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_settings_entity.dart';

import 'package:feedu/features/instructor_settings/data/datasources/instructor_settings_remote_data_source.dart';
import 'package:feedu/features/instructor_settings/data/models/instructor_settings_model.dart';
import 'package:feedu/features/instructor_settings/domain/repositories/instructor_settings_repository_domain.dart';

@LazySingleton(as: InstructorSettingsRepositoryDomain)
class InstructorSettingsRepositoryData implements InstructorSettingsRepositoryDomain{
  final BaseInstructorSettingsRemoteDataSource remoteDataSource;


  InstructorSettingsRepositoryData(this.remoteDataSource);

@override
  Future<Result<InstructorSettingsEntity, Failure>> getInstructorSettings() async {
    try {
      final response = await remoteDataSource.getInstructorSettings();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
