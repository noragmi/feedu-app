import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/navigation_screen/domain/use_cases/navigation_screen_use_case.dart';
import 'package:feedu/features/navigation_screen/presentation/cubit/navigation_screen_state.dart';

class NavigationScreenCubit extends Cubit<NavigationScreenState> {
  final NavigationScreenUseCase _navigationScreenUseCase;

  NavigationScreenCubit(this._navigationScreenUseCase) : super(NavigationScreenInitialState());

  Future<void> getNavigationScreenMethod() async {
    final result = await _navigationScreenUseCase.getNavigationScreen();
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
