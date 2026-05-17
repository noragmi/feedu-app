import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/domain/entities/preferences_entity.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/domain/repositories/preferences_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';

// Wraps the repository for the Cubit.
@lazySingleton
class PreferencesUseCase {
  final PreferencesRepository _repository;

  PreferencesUseCase(this._repository);

  // Get saved preferences.
  Future<Result<PreferencesEntity, Failure>> getPreferences() {
    return _repository.getPreferences();
  }

  // Save preferences.
  Future<Result<void, Failure>> savePreferences(PreferencesEntity prefs) {
    return _repository.savePreferences(prefs);
  }
}
