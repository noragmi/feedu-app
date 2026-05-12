import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_settings/domain/use_cases/instructor_settings_use_case.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_state.dart';

class InstructorSettingsCubit extends Cubit<InstructorSettingsState> {
  final InstructorSettingsUseCase _instructorSettingsUseCase;

  InstructorSettingsCubit(this._instructorSettingsUseCase) : super(InstructorSettingsInitialState());

  Future<void> getInstructorSettingsMethod() async {
    final result = await _instructorSettingsUseCase.getInstructorSettings();
    result.when(
      (success) {
        //here is when success result
      },
      (whenError) {
       //here is when error result
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
