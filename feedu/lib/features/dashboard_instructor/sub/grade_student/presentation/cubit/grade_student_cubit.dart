import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/use_cases/grade_student_use_case.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/presentation/cubit/grade_student_state.dart';

class GradeStudentCubit extends Cubit<GradeStudentState> {
  final GradeStudentUseCase _gradeStudentUseCase;

  GradeStudentCubit(this._gradeStudentUseCase) : super(GradeStudentInitialState());

  Future<void> getGradeStudentMethod() async {
    final result = await _gradeStudentUseCase.getGradeStudent();
    result.when(
      (success) {
        //here is when success result
           emit(
        GradeStudentSuccessState(
          item: success,
        ),
      );
      },
      (whenError) {
            emit(
        GradeStudentErrorState(
          message: whenError.message,
        ),
      );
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
