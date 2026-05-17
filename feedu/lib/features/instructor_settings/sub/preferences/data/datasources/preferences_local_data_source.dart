import 'package:feedu/features/instructor_settings/sub/preferences/domain/entities/preferences_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Contract for preferences storage.
abstract class BasePreferencesLocalDataSource {
  Future<PreferencesEntity> getPreferences();
  Future<void> savePreferences(PreferencesEntity prefs);
}

// Uses SharedPreferences to save settings locally.
@LazySingleton(as: BasePreferencesLocalDataSource)
class PreferencesLocalDataSource extends BasePreferencesLocalDataSource {
  // Storage keys
  static const String _darkModeKey = 'pref_dark_mode';
  static const String _languageKey = 'pref_language';
  static const String _notificationsKey = 'pref_notifications';

  // Read saved prefs, or return defaults if nothing saved.
  @override
  Future<PreferencesEntity> getPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    return PreferencesEntity(
      isDarkMode: prefs.getBool(_darkModeKey) ?? false,
      language: prefs.getString(_languageKey) ?? 'en',
      notificationsEnabled: prefs.getBool(_notificationsKey) ?? true,
    );
  }

  // Save all 3 prefs to storage.
  @override
  Future<void> savePreferences(PreferencesEntity entity) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, entity.isDarkMode);
    await prefs.setString(_languageKey, entity.language);
    await prefs.setBool(_notificationsKey, entity.notificationsEnabled);
  }
}
