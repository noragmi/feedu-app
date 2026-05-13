import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/forget_password/domain/use_cases/forgetpassword_use_case.dart';
import 'package:feedu/features/forget_password/presentation/cubit/forgetpassword_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  final ForgetPasswordUseCase _forgetPasswordUseCase;

  ForgetPasswordCubit(this._forgetPasswordUseCase) : super(ForgetPasswordInitialState());

  Future<void> getForgetPasswordMethod() async {
    final result = await _forgetPasswordUseCase.getForgetPassword();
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
