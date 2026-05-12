import 'package:equatable/equatable.dart';

abstract class DashboardInstructorState extends Equatable {
  const DashboardInstructorState();

  @override
  List<Object?> get props => [];
}

class DashboardInstructorInitialState extends DashboardInstructorState {}
class DashboardInstructorSuccessState extends DashboardInstructorState {}

class DashboardInstructorErrorState extends DashboardInstructorState {
  final String message;
  const DashboardInstructorErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

