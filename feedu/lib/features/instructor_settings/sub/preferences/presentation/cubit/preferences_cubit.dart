import 'package:feedu/features/instructor_settings/sub/preferences/domain/entities/preferences_entity.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/domain/use_cases/preferences_use_case.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/presentation/cubit/preferences_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

// Singleton: one instance shared across the whole app.
@lazySingleton
class PreferencesCubit extends Cubit<PreferencesState> {
  final PreferencesUseCase _useCase;

  PreferencesCubit(this._useCase) : super(PreferencesInitialState());

  // Load saved prefs from storage.
  Future<void> loadPreferences() async {
    emit(PreferencesLoadingState());
    final result = await _useCase.getPreferences();
    result.when(
      (prefs) => emit(PreferencesLoadedState(preferences: prefs)),
      (failure) => emit(PreferencesErrorState(message: failure.message)),
    );
  }

  // Toggle dark mode and save.
  Future<void> toggleDarkMode() async {
    final current = _currentPrefs;
    if (current == null) return;

    final updated = current.copyWith(isDarkMode: !current.isDarkMode);
    await _saveAndEmit(updated);
  }

  // Change language ('en' or 'ar') and save.
  Future<void> changeLanguage(String newLanguage) async {
    final current = _currentPrefs;
    if (current == null) return;

    final updated = current.copyWith(language: newLanguage);
    await _saveAndEmit(updated);
  }

  // Toggle notifications and save.
  Future<void> toggleNotifications() async {
    final current = _currentPrefs;
    if (current == null) return;

    final updated = current.copyWith(
      notificationsEnabled: !current.notificationsEnabled,
    );
    await _saveAndEmit(updated);
  }

  // Helper: get current prefs from state (if loaded).
  PreferencesEntity? get _currentPrefs {
    final s = state;
    if (s is PreferencesLoadedState) return s.preferences;
    return null;
  }

  // Helper: save to storage and emit new state.
  Future<void> _saveAndEmit(PreferencesEntity updated) async {
    final result = await _useCase.savePreferences(updated);
    result.when(
      (_) => emit(PreferencesLoadedState(preferences: updated)),
      (failure) => emit(PreferencesErrorState(message: failure.message)),
    );
  }
}
