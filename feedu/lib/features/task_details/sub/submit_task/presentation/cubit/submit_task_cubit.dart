import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/task_details/sub/submit_task/domain/use_cases/submit_task_use_case.dart';
import 'package:feedu/features/task_details/sub/submit_task/presentation/cubit/submit_task_state.dart';

class SubmitTaskCubit extends Cubit<SubmitTaskState> {
  final SubmitTaskUseCase _submitTaskUseCase;

  SubmitTaskCubit(this._submitTaskUseCase) : super(SubmitTaskInitialState());

  Future<void> getSubmitTaskMethod() async {
    final result = await _submitTaskUseCase.getSubmitTask();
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
