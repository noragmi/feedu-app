import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_dashboard/domain/use_cases/instructor_dashboard_use_case.dart';
import 'package:feedu/features/instructor_dashboard/presentation/cubit/instructor_dashboard_state.dart';

class InstructorDashboardCubit extends Cubit<InstructorDashboardState> {
  final InstructorDashboardUseCase _instructorDashboardUseCase;

  InstructorDashboardCubit(this._instructorDashboardUseCase) : super(InstructorDashboardInitialState());

  Future<void> getInstructorDashboardMethod() async {
    final result = await _instructorDashboardUseCase.getInstructorDashboard();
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
