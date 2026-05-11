import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_grade_second_screen/domain/use_cases/post_grade_second_screen_use_case.dart';
import 'package:feedu/features/post_grade_second_screen/presentation/cubit/post_grade_second_screen_state.dart';

class PostGradeSecondScreenCubit extends Cubit<PostGradeSecondScreenState> {
  final PostGradeSecondScreenUseCase _postGradeSecondScreenUseCase;

  PostGradeSecondScreenCubit(this._postGradeSecondScreenUseCase) : super(PostGradeSecondScreenInitialState());

  Future<void> getPostGradeSecondScreenMethod() async {
    final result = await _postGradeSecondScreenUseCase.getPostGradeSecondScreen();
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
