import 'package:feedu/core/common/enums/task_category.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/post_task_screen/domain/use_cases/post_task_screen_use_case.dart';
import 'package:feedu/features/post_task_screen/presentation/cubit/post_task_screen_state.dart';

class PostTaskScreenCubit extends Cubit<PostTaskScreenState> {
  final PostTaskScreenUseCase _postTaskScreenUseCase;

  PostTaskScreenCubit(this._postTaskScreenUseCase)
    : super(PostTaskScreenInitialState());

  Future<void> postTaskMethod({
    required String title,
    required TaskCategory category,
    required String githubUrl,
    required DateTime deadline,
    String? description,
  }) async {
    emit(PostTaskScreenLoadingState());
    final result = await _postTaskScreenUseCase.postTask(
      title: title.trim(),
      category: category,
      githubUrl: githubUrl.trim(),
      deadline: deadline,
      description: description?.trim(),
    );
    result.when(
      (success) {
        //here is when success result
        emit(PostTaskScreenSuccessState());
      },
      (whenError) {
        //here is when error result
        emit(PostTaskScreenErrorState(message: whenError.message));
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
