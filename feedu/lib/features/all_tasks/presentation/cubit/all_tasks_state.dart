import 'package:equatable/equatable.dart';
import 'package:feedu/core/common/entities/task_entity.dart';

abstract class AllTasksState extends Equatable {
  const AllTasksState();

  @override
  List<Object?> get props => [];
}

class AllTasksInitialState extends AllTasksState {}

class AllTasksLoadingState extends AllTasksState {}

class AllTasksLoadedState extends AllTasksState {
  final List<TaskEntity> tasks;
  const AllTasksLoadedState({required this.tasks});
  @override
  List<Object?> get props => [tasks];
}

class AllTasksErrorState extends AllTasksState {
  final String message;
  const AllTasksErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}
