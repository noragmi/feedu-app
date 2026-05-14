import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/splash/domain/use_cases/splash_use_case.dart';
import 'package:feedu/features/splash/presentation/cubit/splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final SplashUseCase _splashUseCase;

  SplashCubit(this._splashUseCase) : super(SplashInitialState()) {
    checkStatus();
  }

  Future<void> checkStatus() async {
    final result = await _splashUseCase.checkStatus();
    result.when((success) {
      if (success.isLoggedIn) {
        emit(SplashLoggedInState(role: success.role));
      } else {
        emit(SplashNotLoggedInState());
      }
    }, (error) => emit(SplashErrorState(message: error.message)));
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
