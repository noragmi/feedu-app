import 'package:feedu/features/student_settings/domain/use_cases/student_settings_use_case.dart';
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

// Global singleton: one instance for the whole app.
// Data is cached after first load to avoid re-fetching on every navigation.
@lazySingleton
class StudentSettingsCubit extends Cubit<StudentSettingsState> {
  final StudentSettingsUseCase _useCase;

  StudentSettingsCubit(this._useCase) : super(StudentSettingsInitialState());

  Future<void> getCurrentStudent() async {
    // Skip if already cached - keeps Settings page instant on revisit.
    if (state is StudentSettingsSuccessState) return;

    emit(StudentSettingsLoadingState());
    final result = await _useCase.getCurrentStudent();
    result.when(
      (student) => emit(StudentSettingsSuccessState(student: student)),
      (failure) => emit(StudentSettingsErrorState(message: failure.message)),
    );
  }

  /// Enter edit mode — shows TextFields + Save button.
  void enterEditMode() {
    final currentState = state;
    if (currentState is! StudentSettingsSuccessState) return;
    emit(currentState.copyWith(isEditing: true));
  }

  /// Cancel editing — discards changes, back to view mode.
  void cancelEdit() {
    final currentState = state;
    if (currentState is! StudentSettingsSuccessState) return;
    emit(currentState.copyWith(isEditing: false));
  }

  /// Save edited fields.
  /// Returns null on success, error message on failure.
  Future<String?> saveChanges({
    required String email,
    required String github,
  }) async {
    final currentState = state;
    if (currentState is! StudentSettingsSuccessState) return null;

    // Show loader on Save button.
    emit(currentState.copyWith(isSaving: true));

    String? errorMessage;
    final result = await _useCase.updateStudent(email: email, github: github);

    result.when(
      (updatedStudent) {
        // Success: exit edit mode + show new data.
        emit(
          currentState.copyWith(
            student: updatedStudent,
            isEditing: false,
            isSaving: false,
          ),
        );
      },
      (failure) {
        // Failure: stay in edit mode (don't lose user input).
        emit(currentState.copyWith(isSaving: false));
        errorMessage = failure.message;
      },
    );

    return errorMessage;
  }

  Future<void> signOut() async {
    final result = await _useCase.signOut();
    result.when(
      (_) => emit(StudentSettingsInitialState()),
      (failure) => emit(StudentSettingsErrorState(message: failure.message)),
    );
  }
}
