import 'package:feedu/features/instructor_settings/domain/use_cases/instructor_settings_use_case.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

// Global singleton: one instance for the whole app.
// Data is cached after first load to avoid re-fetching on every navigation.
@lazySingleton
class InstructorSettingsCubit extends Cubit<InstructorSettingsState> {
  final InstructorSettingsUseCase _useCase;

  InstructorSettingsCubit(this._useCase)
    : super(InstructorSettingsInitialState());

  Future<void> getCurrentInstructor() async {
    // Skip if already cached - keeps Settings page instant on revisit.
    if (state is InstructorSettingsSuccessState) return;

    emit(InstructorSettingsLoadingState());
    final result = await _useCase.getCurrentInstructor();
    result.when(
      (instructor) {
        emit(InstructorSettingsSuccessState(instructor: instructor));
      },
      (failure) {
        emit(InstructorSettingsErrorState(message: failure.message));
      },
    );
  }

  Future<void> signOut() async {
    final result = await _useCase.signOut();
    result.when(
      (_) {
        // Reset state so next sign-in fetches fresh data for new user.
        emit(InstructorSettingsInitialState());
      },
      (failure) {
        emit(InstructorSettingsErrorState(message: failure.message));
      },
    );
  }
}
