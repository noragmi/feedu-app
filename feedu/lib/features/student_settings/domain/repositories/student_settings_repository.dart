import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_settings/domain/entities/student_entity.dart';
import 'package:multiple_result/multiple_result.dart';

abstract class StudentSettingsRepository {
  Future<Result<StudentEntity, Failure>> getCurrentStudent();
  Future<Result<StudentEntity, Failure>> updateStudent({
    required String email,
    required String github,
  });
  Future<Result<void, Failure>> signOut();
}
