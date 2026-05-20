import 'package:equatable/equatable.dart';

abstract class PostTaskScreenState extends Equatable {
  const PostTaskScreenState();

  @override
  List<Object?> get props => [];
}
class PostTaskScreenInitialState extends PostTaskScreenState {}

class PostTaskScreenLoadingState extends PostTaskScreenState {}

class PostTaskScreenSuccessState extends PostTaskScreenState {}

class PostTaskScreenErrorState extends PostTaskScreenState {
  final String message;
  const PostTaskScreenErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

