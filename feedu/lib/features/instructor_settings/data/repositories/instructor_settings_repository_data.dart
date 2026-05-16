import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_settings/data/datasources/instructor_settings_remote_data_source.dart';
import 'package:feedu/features/instructor_settings/data/models/instructor_model.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:feedu/features/instructor_settings/domain/repositories/instructor_settings_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';

/// Concrete implementation of the InstructorSettingsRepository.
/// Calls the remote data source and wraps the result in Success/Error.
/// On exceptions, returns a ServerFailure (concrete subclass of abstract Failure).
@LazySingleton(as: InstructorSettingsRepository)
class InstructorSettingsRepositoryData implements InstructorSettingsRepository {
  final BaseInstructorSettingsRemoteDataSource _remoteDataSource;

  InstructorSettingsRepositoryData(this._remoteDataSource);

  @override
  Future<Result<InstructorEntity, Failure>> getCurrentInstructor() async {
    try {
      // Fetch model from Supabase
      final InstructorModel model = await _remoteDataSource
          .getCurrentInstructor();
      // Convert data-layer Model to domain-layer Entity
      final InstructorEntity entity = model.toEntity();
      return Success(entity);
    } catch (e) {
      // ServerFailure is a concrete subclass of abstract Failure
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
