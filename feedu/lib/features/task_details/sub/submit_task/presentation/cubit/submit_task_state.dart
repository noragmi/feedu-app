import 'package:equatable/equatable.dart';

abstract class SubmitTaskState extends Equatable {
  const SubmitTaskState();

  @override
  List<Object?> get props => [];
}

class SubmitTaskInitialState extends SubmitTaskState {}

class SubmitTaskLoadingState extends SubmitTaskState {}

class SubmitTaskSuccessState extends SubmitTaskState {}

class SubmitTaskErrorState extends SubmitTaskState {
  final String message;
  const SubmitTaskErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}
