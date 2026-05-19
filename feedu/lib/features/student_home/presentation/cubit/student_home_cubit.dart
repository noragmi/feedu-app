import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/student_home/domain/use_cases/student_home_use_case.dart';
import 'package:feedu/features/student_home/presentation/cubit/student_home_state.dart';

class StudentHomeCubit extends Cubit<StudentHomeState> {
  final StudentHomeUseCase _studentHomeUseCase;

  StudentHomeCubit(this._studentHomeUseCase) : super(StudentHomeInitialState());

  Future<void> getStudentHomeMethod() async {
    final result = await _studentHomeUseCase.getStudentHome();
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
