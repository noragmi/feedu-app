import 'package:equatable/equatable.dart';
import 'package:feedu/core/common/entities/student_dashboard_entity.dart';

abstract class InstructorDashboardMainScreenState extends Equatable {
  const InstructorDashboardMainScreenState();

  @override
  List<Object?> get props => [];
}

class InstructorDashboardMainScreenInitialState extends InstructorDashboardMainScreenState {}
class InstructorDashboardMainScreenSuccessState extends InstructorDashboardMainScreenState {
  final List<StudentDashboardInstructorEntity>student ;

 const  InstructorDashboardMainScreenSuccessState({required this.student});
}
class InstructorDashboardMainScreenLoadingState extends InstructorDashboardMainScreenState {}

class InstructorDashboardMainScreenErrorState extends InstructorDashboardMainScreenState {
  final String message;
  const InstructorDashboardMainScreenErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

