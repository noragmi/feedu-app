import 'package:equatable/equatable.dart';
import 'package:feedu/core/common/entities/task_entity.dart';

abstract class TaskDetailsState extends Equatable {
  const TaskDetailsState();

  @override
  List<Object?> get props => [];
}

class TaskDetailsInitialState extends TaskDetailsState {}
class TaskDetailsScreenLoadingState extends TaskDetailsState {}

class TaskDetailsScreenLoadedState extends TaskDetailsState {
  final TaskEntity task;
  const TaskDetailsScreenLoadedState({required this.task});
  @override
  List<Object?> get props => [task];
}

class TaskDetailsErrorState extends TaskDetailsState {
  final String message;
  const TaskDetailsErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

