import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/domain/use_cases/all_student_performance_use_case.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/presentation/cubit/all_student_performance_state.dart';

class AllStudentPerformanceCubit extends Cubit<AllStudentPerformanceState> {
  final AllStudentPerformanceUseCase _allStudentPerformanceUseCase;

  AllStudentPerformanceCubit(this._allStudentPerformanceUseCase) : super(AllStudentPerformanceInitialState());

  Future<void> getAllStudentPerformanceMethod() async {
    final result = await _allStudentPerformanceUseCase.getAllStudentPerformance();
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
