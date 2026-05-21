import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_grade_third_screen/domain/use_cases/post_grade_third_screen_use_case.dart';
import 'package:feedu/features/post_grade_third_screen/presentation/cubit/post_grade_third_screen_state.dart';

class PostGradeThirdScreenCubit extends Cubit<PostGradeThirdScreenState> {
  final PostGradeThirdScreenUseCase _postGradeThirdScreenUseCase;

  PostGradeThirdScreenCubit(this._postGradeThirdScreenUseCase)
    : super(PostGradeThirdScreenInitialState());

  Future<void> submitGradeMethod({
    required String taskId,
    required String studentId,
    required int gradeTask,
    required String statusGrade,
    String? feedback,
  }) async {
    if (isClosed)
      return; //To solve the Bad state: Cannot emit new states after calling close exception
    emit(PostGradeThirdScreenLoadingState());
    final result = await _postGradeThirdScreenUseCase.submitGrade(
      taskId: taskId,
      studentId: studentId,
      gradeTask: gradeTask,
      statusGrade: statusGrade,
      feedback: feedback,
    );
    if (isClosed) return;
    result.when(
      (success) {
        //here is when success result
        emit(PostGradeThirdScreenSuccessState());
      },
      (whenError) {
        //here is when error result
        emit(PostGradeThirdScreenErrorState(message: whenError.message));
      },
    );
  }

  Future<void> updateGradeMethod({
    required String gradeId,
    required int gradeTask,
    required String statusGrade,
    String? feedback,
  }) async {
    if (isClosed) return;
    emit(PostGradeThirdScreenLoadingState());
    final result = await _postGradeThirdScreenUseCase.updateGrade(
      gradeId: gradeId,
      gradeTask: gradeTask,
      statusGrade: statusGrade,
      feedback: feedback,
    );
    if (isClosed) return;
    result.when(
      (success) {
        //here is when success result
        emit(PostGradeThirdScreenSuccessState());
      },
      (whenError) {
        //here is when error result
        emit(PostGradeThirdScreenErrorState(message: whenError.message));
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
