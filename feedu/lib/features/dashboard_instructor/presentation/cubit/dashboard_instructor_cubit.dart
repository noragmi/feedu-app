import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/dashboard_instructor/domain/use_cases/dashboard_instructor_use_case.dart';
import 'package:feedu/features/dashboard_instructor/presentation/cubit/dashboard_instructor_state.dart';

class DashboardInstructorCubit extends Cubit<DashboardInstructorState> {
  final DashboardInstructorUseCase _dashboardInstructorUseCase;

  DashboardInstructorCubit(this._dashboardInstructorUseCase) : super(DashboardInstructorInitialState());

  Future<void> getDashboardInstructorMethod() async {
    final result = await _dashboardInstructorUseCase.getDashboardInstructor();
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
