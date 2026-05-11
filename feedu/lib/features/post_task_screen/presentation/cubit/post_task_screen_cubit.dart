import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_task_screen/domain/use_cases/post_task_screen_use_case.dart';
import 'package:feedu/features/post_task_screen/presentation/cubit/post_task_screen_state.dart';

class PostTaskScreenCubit extends Cubit<PostTaskScreenState> {
  final PostTaskScreenUseCase _postTaskScreenUseCase;

  PostTaskScreenCubit(this._postTaskScreenUseCase) : super(PostTaskScreenInitialState());

  Future<void> getPostTaskScreenMethod() async {
    final result = await _postTaskScreenUseCase.getPostTaskScreen();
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
