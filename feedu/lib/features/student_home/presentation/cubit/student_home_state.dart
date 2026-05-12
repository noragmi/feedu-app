import 'package:equatable/equatable.dart';

abstract class StudentHomeState extends Equatable {
  const StudentHomeState();

  @override
  List<Object?> get props => [];
}

class StudentHomeInitialState extends StudentHomeState {}
class StudentHomeSuccessState extends StudentHomeState {}

class StudentHomeErrorState extends StudentHomeState {
  final String message;
  const StudentHomeErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

