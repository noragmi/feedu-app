import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_settings/data/datasources/student_settings_remote_data_source.dart';
import 'package:feedu/features/student_settings/data/models/student_model.dart';
import 'package:feedu/features/student_settings/domain/entities/student_entity.dart';
import 'package:feedu/features/student_settings/domain/repositories/student_settings_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';

@LazySingleton(as: StudentSettingsRepository)
class StudentSettingsRepositoryData extends StudentSettingsRepository {
  final BaseStudentSettingsRemoteDataSource _remoteDataSource;

  StudentSettingsRepositoryData(this._remoteDataSource);

  @override
  Future<Result<StudentEntity, Failure>> getCurrentStudent() async {
    try {
      final model = await _remoteDataSource.getCurrentStudent();
      return Success(model.toEntity());
    } catch (e) {
      return Error(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<StudentEntity, Failure>> updateStudent({
    required String email,
    required String github,
  }) async {
    try {
      final model = await _remoteDataSource.updateStudent(
        email: email,
        github: github,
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
      return Success(null);
    } catch (e) {
      return Error(ServerFailure(e.toString()));
    }
  }
}
