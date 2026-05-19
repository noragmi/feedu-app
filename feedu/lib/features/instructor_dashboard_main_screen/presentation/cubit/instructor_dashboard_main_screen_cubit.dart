import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/domain/use_cases/instructor_dashboard_main_screen_use_case.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/presentation/cubit/instructor_dashboard_main_screen_state.dart';

class InstructorDashboardMainScreenCubit extends Cubit<InstructorDashboardMainScreenState> {
  final InstructorDashboardMainScreenUseCase _instructorDashboardMainScreenUseCase;

  InstructorDashboardMainScreenCubit(this._instructorDashboardMainScreenUseCase) : super(InstructorDashboardMainScreenInitialState());

  Future<void> getInstructorDashboardMainScreenMethod() async {
    final result = await _instructorDashboardMainScreenUseCase.getInstructorDashboardMainScreen();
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
