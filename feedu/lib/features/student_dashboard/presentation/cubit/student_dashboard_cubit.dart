import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/student_dashboard/domain/use_cases/student_dashboard_use_case.dart';
import 'package:feedu/features/student_dashboard/presentation/cubit/student_dashboard_state.dart';

class StudentDashboardCubit extends Cubit<StudentDashboardState> {
  final StudentDashboardUseCase _studentDashboardUseCase;

  StudentDashboardCubit(this._studentDashboardUseCase) : super(StudentDashboardInitialState());

  Future<void> getStudentDashboardMethod() async {
    final result = await _studentDashboardUseCase.getStudentDashboard();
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
