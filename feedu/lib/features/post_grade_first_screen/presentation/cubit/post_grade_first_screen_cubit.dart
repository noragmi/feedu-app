import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_grade_first_screen/domain/use_cases/post_grade_first_screen_use_case.dart';
import 'package:feedu/features/post_grade_first_screen/presentation/cubit/post_grade_first_screen_state.dart';

class PostGradeFirstScreenCubit extends Cubit<PostGradeFirstScreenState> {
  final PostGradeFirstScreenUseCase _postGradeFirstScreenUseCase;

  PostGradeFirstScreenCubit(this._postGradeFirstScreenUseCase) : super(PostGradeFirstScreenInitialState());

  Future<void> getPostGradeFirstScreenMethod() async {
    final result = await _postGradeFirstScreenUseCase.getPostGradeFirstScreen();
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
