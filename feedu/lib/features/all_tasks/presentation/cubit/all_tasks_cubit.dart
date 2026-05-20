import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/all_tasks/domain/use_cases/all_tasks_use_case.dart';
import 'package:feedu/features/all_tasks/presentation/cubit/all_tasks_state.dart';

class AllTasksCubit extends Cubit<AllTasksState> {
  final AllTasksUseCase _allTasksUseCase;

  AllTasksCubit(this._allTasksUseCase) : super(AllTasksInitialState()) {
    getAllTasksMethod();
  }

  Future<void> getAllTasksMethod() async {
    emit(AllTasksLoadingState());
    final result = await _allTasksUseCase.getAllTasks();
    result.when(
      (success) {
        //here is when success result
        emit(AllTasksLoadedState(tasks: success));
      },
      (whenError) {
        //here is when error result
        emit(AllTasksErrorState(message: whenError.message));
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
