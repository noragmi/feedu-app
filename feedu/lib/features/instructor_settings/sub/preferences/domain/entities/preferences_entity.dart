/// Represents the user's app preferences.
/// All fields are persisted to SharedPreferences.
class PreferencesEntity {
  final bool isDarkMode;
  final String language; // 'en' or 'ar'
  final bool notificationsEnabled;

  const PreferencesEntity({
    required this.isDarkMode,
    required this.language,
    required this.notificationsEnabled,
  });

  /// Default preferences when nothing is stored yet.
  factory PreferencesEntity.defaults() {
    return const PreferencesEntity(
      isDarkMode: false,
      language: 'en',
      notificationsEnabled: true,
    );
  }

  /// Returns a copy with some fields updated.
  /// Useful when toggling a single setting.
  PreferencesEntity copyWith({
    bool? isDarkMode,
    String? language,
    bool? notificationsEnabled,
  }) {
    return PreferencesEntity(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      language: language ?? this.language,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}
