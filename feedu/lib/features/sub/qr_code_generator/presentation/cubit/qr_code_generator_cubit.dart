import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/sub/qr_code_generator/domain/use_cases/qr_code_generator_use_case.dart';
import 'package:feedu/features/sub/qr_code_generator/presentation/cubit/qr_code_generator_state.dart';

class QrCodeGeneratorCubit extends Cubit<QrCodeGeneratorState> {
  final QrCodeGeneratorUseCase _qrCodeGeneratorUseCase;

  QrCodeGeneratorCubit(this._qrCodeGeneratorUseCase) : super(QrCodeGeneratorInitialState());

  Future<void> getQrCodeGeneratorMethod() async {
     emit(QrCodeGeneratorLoadingState());
    final result = await _qrCodeGeneratorUseCase.getQrCodeGenerator();
    result.when(
      (success) {
       emit(QrCodeGeneratorSuccessState(qrValue:success.idClassRoom));// this mean send to the ui it resived and then send
      },
      (whenError) {
        emit(QrCodeGeneratorErrorState(message: whenError.message));
       //here is when error result
      },
    );
  }
  /*Future<void> getQrCodeValue() async {
    emit(QrCodeGeneratorLoadingState());

    try {
      final value = await repository.getQrValue();

      emit(QrCodeGeneratorSuccessState(value));
    } catch (e) {
      emit(QrCodeGeneratorErrorState(e.toString()));
    }
  } */

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
