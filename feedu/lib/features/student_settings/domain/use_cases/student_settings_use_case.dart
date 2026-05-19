import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_settings/domain/entities/student_entity.dart';
import 'package:feedu/features/student_settings/domain/repositories/student_settings_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';

@lazySingleton
class StudentSettingsUseCase {
  final StudentSettingsRepository _repository;

  StudentSettingsUseCase(this._repository);

  Future<Result<StudentEntity, Failure>> getCurrentStudent() {
    return _repository.getCurrentStudent();
  }

  Future<Result<StudentEntity, Failure>> updateStudent({
    required String email,
    required String github,
  }) {
    return _repository.updateStudent(email: email, github: github);
  }

  Future<Result<void, Failure>> signOut() {
    return _repository.signOut();
  }
}
