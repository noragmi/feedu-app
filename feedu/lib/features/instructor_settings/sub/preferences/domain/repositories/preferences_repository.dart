import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/domain/entities/preferences_entity.dart';
import 'package:multiple_result/multiple_result.dart';

/// Domain contract for user preferences operations.
/// Data layer implementations must follow this signature.
abstract class PreferencesRepository {
  /// Load saved preferences from local storage.
  /// Returns defaults if nothing is stored yet.
  Future<Result<PreferencesEntity, Failure>> getPreferences();

  /// Save the full preferences object to local storage.
  Future<Result<void, Failure>> savePreferences(PreferencesEntity preferences);
}
