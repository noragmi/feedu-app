import 'package:equatable/equatable.dart';

abstract class ForgetpasswordState extends Equatable {
  const ForgetpasswordState();

  @override
  List<Object?> get props => [];
}

class ForgetpasswordInitialState extends ForgetpasswordState {}
class ForgetpasswordSuccessState extends ForgetpasswordState {}

class ForgetpasswordErrorState extends ForgetpasswordState {
  final String message;
  const ForgetpasswordErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

