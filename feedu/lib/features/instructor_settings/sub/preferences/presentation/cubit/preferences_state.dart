import 'package:equatable/equatable.dart';
import 'package:feedu/features/instructor_settings/sub/preferences/domain/entities/preferences_entity.dart';

abstract class PreferencesState extends Equatable {
  const PreferencesState();

  @override
  List<Object?> get props => [];
}

class PreferencesInitialState extends PreferencesState {}

class PreferencesLoadingState extends PreferencesState {}

// Holds the current preferences (loaded or just updated).
class PreferencesLoadedState extends PreferencesState {
  final PreferencesEntity preferences;
  const PreferencesLoadedState({required this.preferences});

  @override
  List<Object?> get props => [preferences];
}

class PreferencesErrorState extends PreferencesState {
  final String message;
  const PreferencesErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
