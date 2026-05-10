import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_home/sub/post_task/domain/use_cases/post_task_use_case.dart';
import 'package:feedu/features/instructor_home/sub/post_task/presentation/cubit/post_task_state.dart';

class PostTaskCubit extends Cubit<PostTaskState> {
  final PostTaskUseCase _postTaskUseCase;

  PostTaskCubit(this._postTaskUseCase) : super(PostTaskInitialState());

  Future<void> getPostTaskMethod() async {
    final result = await _postTaskUseCase.getPostTask();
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
