import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_grade_third_screen/domain/use_cases/post_grade_third_screen_use_case.dart';
import 'package:feedu/features/post_grade_third_screen/presentation/cubit/post_grade_third_screen_state.dart';

class PostGradeThirdScreenCubit extends Cubit<PostGradeThirdScreenState> {
  final PostGradeThirdScreenUseCase _postGradeThirdScreenUseCase;

  PostGradeThirdScreenCubit(this._postGradeThirdScreenUseCase) : super(PostGradeThirdScreenInitialState());

  Future<void> getPostGradeThirdScreenMethod() async {
    final result = await _postGradeThirdScreenUseCase.getPostGradeThirdScreen();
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
