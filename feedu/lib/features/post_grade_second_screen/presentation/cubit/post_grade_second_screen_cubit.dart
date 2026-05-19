import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_grade_second_screen/domain/use_cases/post_grade_second_screen_use_case.dart';
import 'package:feedu/features/post_grade_second_screen/presentation/cubit/post_grade_second_screen_state.dart';

class PostGradeSecondScreenCubit extends Cubit<PostGradeSecondScreenState> {
  final PostGradeSecondScreenUseCase _postGradeSecondScreenUseCase;

  PostGradeSecondScreenCubit(this._postGradeSecondScreenUseCase)
    : super(PostGradeSecondScreenInitialState());

  Future<void> getSubmissionsForStudent({required String studentId}) async {
    emit(PostGradeSecondScreenLoadingState());
    final result = await _postGradeSecondScreenUseCase.getSubmissionsForStudent(
      studentId: studentId,
    );
    result.when(
      (success) {
        //here is when success result
        emit(PostGradeSecondScreenLoadedState(submissions: success));
      },
      (whenError) {
        //here is when error result
        emit(PostGradeSecondScreenErrorState(message: whenError.message));
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
