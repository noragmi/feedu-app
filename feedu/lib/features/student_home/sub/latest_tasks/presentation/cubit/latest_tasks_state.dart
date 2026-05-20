import 'package:equatable/equatable.dart';
import 'package:feedu/core/common/entities/task_entity.dart';

abstract class LatestTasksState extends Equatable {
  const LatestTasksState();

  @override
  List<Object?> get props => [];
}

class LatestTasksInitialState extends LatestTasksState {}

class LatestTasksLoadingState extends LatestTasksState {}

class LatestTasksLoadedState extends LatestTasksState {
  final List<TaskEntity> tasks;

  const LatestTasksLoadedState({required this.tasks});

  @override
  List<Object?> get props => [tasks];
}

class LatestTasksErrorState extends LatestTasksState {
  final String message;
  const LatestTasksErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}
