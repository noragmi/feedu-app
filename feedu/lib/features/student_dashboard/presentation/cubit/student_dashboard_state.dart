import 'package:equatable/equatable.dart';

abstract class StudentDashboardState extends Equatable {
  const StudentDashboardState();

  @override
  List<Object?> get props => [];
}

class StudentDashboardInitialState extends StudentDashboardState {}
class StudentDashboardSuccessState extends StudentDashboardState {}

class StudentDashboardErrorState extends StudentDashboardState {
  final String message;
  const StudentDashboardErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

