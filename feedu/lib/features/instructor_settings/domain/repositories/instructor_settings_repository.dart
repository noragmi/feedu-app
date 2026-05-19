import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:multiple_result/multiple_result.dart';

abstract class InstructorSettingsRepository {
  Future<Result<InstructorEntity, Failure>> getCurrentInstructor();

  Future<Result<InstructorEntity, Failure>> updateInstructor({
    required String firstName,
    required String lastName,
    required String email,
  });

  Future<Result<void, Failure>> signOut();
}
