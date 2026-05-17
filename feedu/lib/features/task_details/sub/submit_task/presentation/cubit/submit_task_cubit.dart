import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/task_details/sub/submit_task/domain/use_cases/submit_task_use_case.dart';
import 'package:feedu/features/task_details/sub/submit_task/presentation/cubit/submit_task_state.dart';

class SubmitTaskCubit extends Cubit<SubmitTaskState> {
  final SubmitTaskUseCase _submitTaskUseCase;

  SubmitTaskCubit(this._submitTaskUseCase) : super(SubmitTaskInitialState());

  Future<void> markAsAccepted(String taskId) async {
    final result = await _submitTaskUseCase.markAsAccepted(taskId);
    result.when(
      (success) {
        //here is when success result in this case do nothing
      },
      (whenError) {
        //here is when error result
        emit(SubmitTaskErrorState(message: whenError.message));
      },
    );
  }

  Future<void> submitRepoUrl({
    required String taskId,
    required String repoUrl,
  }) async {
    emit(SubmitTaskLoadingState());
    final result = await _submitTaskUseCase.submitRepoUrl(
      taskId: taskId,
      repoUrl: repoUrl,
    );
    result.when(
      (success) {
        //here is when success result
        emit(SubmitTaskSuccessState());
      },
      (whenError) {
        //here is when error result
        emit(SubmitTaskErrorState(message: whenError.message));
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
