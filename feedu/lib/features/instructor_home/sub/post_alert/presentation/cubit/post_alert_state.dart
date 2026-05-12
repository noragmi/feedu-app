import 'package:equatable/equatable.dart';

abstract class PostAlertState extends Equatable {
  const PostAlertState();

  @override
  List<Object?> get props => [];
}

class PostAlertInitialState extends PostAlertState {}
class PostAlertSuccessState extends PostAlertState {}

class PostAlertErrorState extends PostAlertState {
  final String message;
  const PostAlertErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

