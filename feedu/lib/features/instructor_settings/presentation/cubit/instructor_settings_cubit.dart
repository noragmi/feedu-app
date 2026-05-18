import 'package:feedu/features/instructor_settings/domain/use_cases/instructor_settings_use_case.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class InstructorSettingsCubit extends Cubit<InstructorSettingsState> {
  final InstructorSettingsUseCase _useCase;

  InstructorSettingsCubit(this._useCase)
    : super(InstructorSettingsInitialState());

  Future<void> getCurrentInstructor() async {
    if (state is InstructorSettingsSuccessState) return;

    emit(InstructorSettingsLoadingState());
    final result = await _useCase.getCurrentInstructor();
    result.when(
      (instructor) =>
          emit(InstructorSettingsSuccessState(instructor: instructor)),
      (failure) => emit(InstructorSettingsErrorState(message: failure.message)),
    );
  }

  /// Enter edit mode — shows TextFields + Save button.
  void enterEditMode() {
    final currentState = state;
    if (currentState is! InstructorSettingsSuccessState) return;
    emit(currentState.copyWith(isEditing: true));
  }

  /// Cancel editing — discards changes, back to view mode.
  void cancelEdit() {
    final currentState = state;
    if (currentState is! InstructorSettingsSuccessState) return;
    emit(currentState.copyWith(isEditing: false));
  }

  /// Save edited fields. Returns null on success, error message on failure.
  Future<String?> saveChanges({
    required String firstName,
    required String lastName,
    required String email,
  }) async {
    final currentState = state;
    if (currentState is! InstructorSettingsSuccessState) return null;

    emit(currentState.copyWith(isSaving: true));

    String? errorMessage;
    final result = await _useCase.updateInstructor(
      firstName: firstName,
      lastName: lastName,
      email: email,
    );

    result.when(
      (updatedInstructor) {
        emit(
          currentState.copyWith(
            instructor: updatedInstructor,
            isEditing: false,
            isSaving: false,
          ),
        );
      },
      (failure) {
        emit(currentState.copyWith(isSaving: false));
        errorMessage = failure.message;
      },
    );

    return errorMessage;
  }

  Future<void> signOut() async {
    final result = await _useCase.signOut();
    result.when(
      (_) => emit(InstructorSettingsInitialState()),
      (failure) => emit(InstructorSettingsErrorState(message: failure.message)),
    );
  }
}
