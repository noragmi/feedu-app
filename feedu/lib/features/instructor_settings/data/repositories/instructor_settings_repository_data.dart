import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_settings/data/datasources/instructor_settings_remote_data_source.dart';
import 'package:feedu/features/instructor_settings/data/models/instructor_model.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:feedu/features/instructor_settings/domain/repositories/instructor_settings_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';

@LazySingleton(as: InstructorSettingsRepository)
class InstructorSettingsRepositoryData implements InstructorSettingsRepository {
  final BaseInstructorSettingsRemoteDataSource _remoteDataSource;

  InstructorSettingsRepositoryData(this._remoteDataSource);

  @override
  Future<Result<InstructorEntity, Failure>> getCurrentInstructor() async {
    try {
      final InstructorModel model = await _remoteDataSource
          .getCurrentInstructor();
      return Success(model.toEntity());
    } catch (e) {
      return Error(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<InstructorEntity, Failure>> updateInstructor({
    required String firstName,
    required String lastName,
    required String email,
  }) async {
    try {
      final InstructorModel model = await _remoteDataSource.updateInstructor(
        firstName: firstName,
        lastName: lastName,
        email: email,
      );
      return Success(model.toEntity());
    } catch (e) {
      return Error(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<void, Failure>> signOut() async {
    try {
      await _remoteDataSource.signOut();
      return const Success(null);
    } catch (e) {
      return Error(ServerFailure(e.toString()));
    }
  }
}
