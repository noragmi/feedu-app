import 'package:equatable/equatable.dart';

abstract class InstructorDashboardState extends Equatable {
  const InstructorDashboardState();

  @override
  List<Object?> get props => [];
}

class InstructorDashboardInitialState extends InstructorDashboardState {}
class InstructorDashboardSuccessState extends InstructorDashboardState {}

class InstructorDashboardErrorState extends InstructorDashboardState {
  final String message;
  const InstructorDashboardErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

