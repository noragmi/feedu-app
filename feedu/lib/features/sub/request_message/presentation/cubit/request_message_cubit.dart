import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/sub/request_message/domain/use_cases/request_message_use_case.dart';
import 'package:feedu/features/sub/request_message/presentation/cubit/request_message_state.dart';

class RequestMessageCubit extends Cubit<RequestMessageState> {
  final RequestMessageUseCase _requestMessageUseCase;

  RequestMessageCubit(this._requestMessageUseCase)
      : super(RequestMessageInitialState());

  Future<void> getRequestMessagesMethod( {  required String bootcampId,}) async {
    emit(RequestMessageLoadingState());

    final result = await _requestMessageUseCase.getRequestMessages(bootcampId: bootcampId);

    result.when(
      (success) {
        emit(RequestMessageSuccessState(requests: success));
      },
      (whenError) {
        emit(RequestMessageErrorState(message: whenError.message));
      },
    );
  }


  Future<void> addRequestMessageMethod({
    required String studentId,
    required String bootcampId,
    required String bootcampName,
  }) async {
    emit(RequestMessageLoadingState());

    final result = await _requestMessageUseCase.addRequestMessage(
      studentId: studentId,
      bootcampId: bootcampId,
      bootcampName: bootcampName,
    );

    result.when(
      (success) {
        getRequestMessagesMethod(bootcampId: bootcampId);
      },
      (whenError) {
        emit(RequestMessageErrorState(message: whenError.message));
      },
    );
  }




  Future<void> deleteRequestMessageMethod({
    required String studentId, required String bootcampId
  }) async {
    emit(RequestMessageLoadingState());

    final result = await _requestMessageUseCase.deleteRequestMessage( studentId :studentId, bootcampId:bootcampId);

    result.when(
      (success) {
        getRequestMessagesMethod(bootcampId: bootcampId);
      },
      (whenError) {
        emit(RequestMessageErrorState(message: whenError.message));
      },
    );
  }


  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
