import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';
import 'package:multiple_result/multiple_result.dart';

/// Domain contract for instructor settings operations.
/// Data layer implementations must follow this signature.
abstract class InstructorSettingsRepository {
  /// Fetch the currently logged-in instructor's profile.
  Future<Result<InstructorEntity, Failure>> getCurrentInstructor();

  /// Sign the user out of Supabase auth.
  Future<Result<void, Failure>> signOut();
}
