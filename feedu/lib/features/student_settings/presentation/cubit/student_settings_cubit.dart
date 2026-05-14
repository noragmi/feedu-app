import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/student_settings/domain/use_cases/student_settings_use_case.dart';
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_state.dart';

class StudentSettingsCubit extends Cubit<StudentSettingsState> {
  final StudentSettingsUseCase _studentSettingsUseCase;

  StudentSettingsCubit(this._studentSettingsUseCase) : super(StudentSettingsInitialState());

  Future<void> getStudentSettingsMethod() async {
    final result = await _studentSettingsUseCase.getStudentSettings();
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
