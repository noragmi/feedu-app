import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/sign_up/domain/use_cases/sign_up_use_case.dart';
import 'package:feedu/features/sign_up/presentation/cubit/sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpUseCase _signUpUseCase;

  SignUpCubit(this._signUpUseCase) : super(SignUpInitialState());

  Future<void> signUpMethod({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String nationalId,
  }) async {
    print("Before Signup");
    final result = await _signUpUseCase.signUp(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      nationalId: nationalId,
    );
    print("After Signup");
    result.when(
      (success) {
        //here is when success result
        emit(SignUpSuccessState(user: success));
      },
      (whenError) {
        //here is when error result
        emit(SignUpErrorState(message: whenError.message));
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
