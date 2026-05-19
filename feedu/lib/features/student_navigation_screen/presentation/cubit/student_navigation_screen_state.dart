import 'package:equatable/equatable.dart';

abstract class StudentNavigationScreenState extends Equatable {
  const StudentNavigationScreenState();

  @override
  List<Object?> get props => [];
}

class StudentNavigationScreenInitialState extends StudentNavigationScreenState {}
class StudentNavigationScreenSuccessState extends StudentNavigationScreenState {}

class StudentNavigationScreenErrorState extends StudentNavigationScreenState {
  final String message;
  const StudentNavigationScreenErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

