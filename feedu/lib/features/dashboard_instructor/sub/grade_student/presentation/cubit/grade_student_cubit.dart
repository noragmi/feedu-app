import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/entities/grade_student_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/use_cases/grade_student_use_case.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/presentation/cubit/grade_student_state.dart';

class GradeStudentCubit extends Cubit<GradeStudentState> {
  final GradeStudentUseCase _gradeStudentUseCase;

  GradeStudentCubit(this._gradeStudentUseCase) : super(GradeStudentInitialState());

  Future<void> getGradeStudentMethod() async {
    final result = await _gradeStudentUseCase.getGradeStudent();



    final   grade=[
      GradeStudentEntity(
    id: 1,
    status: 'Accepted',
    grade: 95,
    projectName: 'Flutter Dashboard',
    type: 'Assignment',
  ),

  GradeStudentEntity(
    id: 2,
    status: 'Rejected',
    grade: 45,
    projectName: 'Database Design',
    type: 'Quiz',
  ),


    
        GradeStudentEntity(
    id: 3,
    status: 'Pending',
    grade: 0,
    projectName: 'AI Presentation',
    type: 'Project',
  ),

  GradeStudentEntity(
    id: 4,
    status: 'Accepted',
    grade: 88,
    projectName: 'Clean Architecture',
    type: 'Assignment',
  ),

  GradeStudentEntity(
    id: 5,
    status: 'Late',
    grade: 60,
    projectName: 'Supabase Task',
    type: 'Homework',
  ),

/* GradeStudentEntity

final int id;
  final String status;
  final int grade;
  final String projectName;
  final String type;*/


    ];   
    emit(GradeStudentSuccessState(item: grade));       
 /*   result.when(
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
    );*/
  }
  
  

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
