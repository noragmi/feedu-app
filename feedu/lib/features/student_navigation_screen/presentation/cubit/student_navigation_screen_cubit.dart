import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/student_navigation_screen/domain/use_cases/student_navigation_screen_use_case.dart';
import 'package:feedu/features/student_navigation_screen/presentation/cubit/student_navigation_screen_state.dart';

class StudentNavigationScreenCubit extends Cubit<StudentNavigationScreenState> {
  final StudentNavigationScreenUseCase _studentNavigationScreenUseCase;

  StudentNavigationScreenCubit(this._studentNavigationScreenUseCase) : super(StudentNavigationScreenInitialState());

  Future<void> getStudentNavigationScreenMethod() async {
    final result = await _studentNavigationScreenUseCase.getStudentNavigationScreen();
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
