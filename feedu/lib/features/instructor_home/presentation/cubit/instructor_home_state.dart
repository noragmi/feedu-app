import 'package:equatable/equatable.dart';

abstract class InstructorHomeState extends Equatable {
  const InstructorHomeState();

  @override
  List<Object?> get props => [];
}

class InstructorHomeInitialState extends InstructorHomeState {}
class InstructorHomeSuccessState extends InstructorHomeState {}

class InstructorHomeErrorState extends InstructorHomeState {
  final String message;
  const InstructorHomeErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

