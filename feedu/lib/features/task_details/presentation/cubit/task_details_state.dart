import 'package:equatable/equatable.dart';

abstract class TaskDetailsState extends Equatable {
  const TaskDetailsState();

  @override
  List<Object?> get props => [];
}

class TaskDetailsInitialState extends TaskDetailsState {}
class TaskDetailsSuccessState extends TaskDetailsState {}

class TaskDetailsErrorState extends TaskDetailsState {
  final String message;
  const TaskDetailsErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

