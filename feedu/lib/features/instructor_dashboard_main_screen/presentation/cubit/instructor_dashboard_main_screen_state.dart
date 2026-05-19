import 'package:equatable/equatable.dart';

abstract class InstructorDashboardMainScreenState extends Equatable {
  const InstructorDashboardMainScreenState();

  @override
  List<Object?> get props => [];
}

class InstructorDashboardMainScreenInitialState extends InstructorDashboardMainScreenState {}
class InstructorDashboardMainScreenSuccessState extends InstructorDashboardMainScreenState {}

class InstructorDashboardMainScreenErrorState extends InstructorDashboardMainScreenState {
  final String message;
  const InstructorDashboardMainScreenErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

