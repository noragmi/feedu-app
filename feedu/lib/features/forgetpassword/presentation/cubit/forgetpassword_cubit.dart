import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/forgetpassword/domain/use_cases/forgetpassword_use_case.dart';
import 'package:feedu/features/forgetpassword/presentation/cubit/forgetpassword_state.dart';

class ForgetpasswordCubit extends Cubit<ForgetpasswordState> {
  final ForgetpasswordUseCase _forgetpasswordUseCase;

  ForgetpasswordCubit(this._forgetpasswordUseCase) : super(ForgetpasswordInitialState());

  Future<void> getForgetpasswordMethod() async {
    final result = await _forgetpasswordUseCase.getForgetpassword();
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
