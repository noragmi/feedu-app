import 'package:equatable/equatable.dart';

abstract class AllTasksState extends Equatable {
  const AllTasksState();

  @override
  List<Object?> get props => [];
}

class AllTasksInitialState extends AllTasksState {}
class AllTasksSuccessState extends AllTasksState {}

class AllTasksErrorState extends AllTasksState {
  final String message;
  const AllTasksErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

