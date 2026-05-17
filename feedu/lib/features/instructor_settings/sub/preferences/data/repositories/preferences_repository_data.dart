import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/data/datasources/preferences_local_data_source.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/domain/entities/preferences_entity.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/domain/repositories/preferences_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';

// Calls the local data source and wraps results in Success/Error.
@LazySingleton(as: PreferencesRepository)
class PreferencesRepositoryData implements PreferencesRepository {
  final BasePreferencesLocalDataSource _localDataSource;

  PreferencesRepositoryData(this._localDataSource);

  @override
  Future<Result<PreferencesEntity, Failure>> getPreferences() async {
    try {
      final entity = await _localDataSource.getPreferences();
      return Success(entity);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Result<void, Failure>> savePreferences(PreferencesEntity prefs) async {
    try {
      await _localDataSource.savePreferences(prefs);
      return const Success(null);
    } catch (e) {
      return Error(CacheFailure(e.toString()));
    }
  }
}
