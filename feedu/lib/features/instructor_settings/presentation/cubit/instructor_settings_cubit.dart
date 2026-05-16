import 'package:feedu/features/instructor_settings/domain/use_cases/instructor_settings_use_case.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class InstructorSettingsCubit extends Cubit<InstructorSettingsState> {
  final InstructorSettingsUseCase _useCase;

  InstructorSettingsCubit(this._useCase)
    : super(InstructorSettingsInitialState());

  Future<void> getCurrentInstructor() async {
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
    result.when((_) {}, (failure) {
      emit(InstructorSettingsErrorState(message: failure.message));
    });
  }
}
