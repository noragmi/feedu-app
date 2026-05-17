import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/student_home/sub/latest_tasks/domain/use_cases/latest_tasks_use_case.dart';
import 'package:feedu/features/student_home/sub/latest_tasks/presentation/cubit/latest_tasks_state.dart';

class LatestTasksCubit extends Cubit<LatestTasksState> {
  final LatestTasksUseCase _latestTasksUseCase;

  LatestTasksCubit(this._latestTasksUseCase)
    : super(LatestTasksInitialState()) {
    getLatestTasksMethod();
  }

  Future<void> getLatestTasksMethod() async {
    emit(LatestTasksLoadingState());
    final result = await _latestTasksUseCase.getLatestTasks();
    result.when(
      (success) {
        //here is when success result
        emit(LatestTasksLoadedState(tasks: success));
      },
      (whenError) {
        //here is when error result
        emit(LatestTasksErrorState(message: whenError.message));
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
