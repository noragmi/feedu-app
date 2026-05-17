import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/task_details/domain/use_cases/task_details_use_case.dart';
import 'package:feedu/features/task_details/presentation/cubit/task_details_state.dart';

class TaskDetailsCubit extends Cubit<TaskDetailsState> {
  final TaskDetailsUseCase _taskDetailsUseCase;

  TaskDetailsCubit(this._taskDetailsUseCase) : super(TaskDetailsInitialState());

  Future<void> getTaskDetailsMethod() async {
    final result = await _taskDetailsUseCase.getTaskDetails();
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
