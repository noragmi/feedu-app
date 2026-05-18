import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:feedu/features/instructor_settings/domain/repositories/instructor_settings_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';

@lazySingleton
class InstructorSettingsUseCase {
  final InstructorSettingsRepository _repository;

  InstructorSettingsUseCase(this._repository);

  Future<Result<InstructorEntity, Failure>> getCurrentInstructor() {
    return _repository.getCurrentInstructor();
  }

  Future<Result<InstructorEntity, Failure>> updateInstructor({
    required String firstName,
    required String lastName,
    required String email,
  }) {
    return _repository.updateInstructor(
      firstName: firstName,
      lastName: lastName,
      email: email,
    );
  }

  Future<Result<void, Failure>> signOut() {
    return _repository.signOut();
  }
}
