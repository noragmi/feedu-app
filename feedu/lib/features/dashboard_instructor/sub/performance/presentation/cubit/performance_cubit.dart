import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/use_cases/performance_use_case.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/cubit/performance_state.dart';

class PerformanceCubit extends Cubit<PerformanceState> {
  final PerformanceUseCase _performanceUseCase;

  PerformanceCubit(this._performanceUseCase) : super(PerformanceInitialState());

  Future<void> getPerformanceMethod() async {
    final result = await _performanceUseCase.getPerformance();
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
