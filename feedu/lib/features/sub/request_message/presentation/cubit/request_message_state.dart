import 'package:equatable/equatable.dart';
import 'package:feedu/features/sub/request_message/domain/entities/request_message_entity.dart';


abstract class RequestMessageState extends Equatable {
  const RequestMessageState();

  @override
  List<Object?> get props => [];
}

class RequestMessageInitialState extends RequestMessageState {}

class RequestMessageLoadingState extends RequestMessageState {}

class RequestMessageSuccessState extends RequestMessageState {
  final List<RequestMessageEntity> requests;

  const RequestMessageSuccessState({
    required this.requests,
  });

  @override
  List<Object?> get props => [requests];
}

class RequestMessageErrorState extends RequestMessageState {
  final String message;

  const RequestMessageErrorState({
    required this.message,
  });

  @override
  List<Object?> get props => [message];
}