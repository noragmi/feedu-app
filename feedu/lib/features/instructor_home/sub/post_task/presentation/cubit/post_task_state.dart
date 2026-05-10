import 'package:equatable/equatable.dart';

abstract class PostTaskState extends Equatable {
  const PostTaskState();

  @override
  List<Object?> get props => [];
}

class PostTaskInitialState extends PostTaskState {}
class PostTaskSuccessState extends PostTaskState {}

class PostTaskErrorState extends PostTaskState {
  final String message;
  const PostTaskErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

