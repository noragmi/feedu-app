import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_home/sub/post_grade/domain/use_cases/post_grade_use_case.dart';
import 'package:feedu/features/instructor_home/sub/post_grade/presentation/cubit/post_grade_state.dart';

class PostGradeCubit extends Cubit<PostGradeState> {
  final PostGradeUseCase _postGradeUseCase;

  PostGradeCubit(this._postGradeUseCase) : super(PostGradeInitialState());

  Future<void> getPostGradeMethod() async {
    final result = await _postGradeUseCase.getPostGrade();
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
