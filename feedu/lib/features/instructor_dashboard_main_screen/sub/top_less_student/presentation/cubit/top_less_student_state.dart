import 'package:equatable/equatable.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/entities/student_rank_item.dart';

abstract class TopLessStudentState extends Equatable {
  const TopLessStudentState();

  @override
  List<Object?> get props => [];
}

class TopLessStudentInitialState extends TopLessStudentState {}

class TopLessStudentLoadingState extends TopLessStudentState {}

class TopLessStudentSuccessState extends TopLessStudentState {
  final List<StudentRankItem> students;
  final bool isTop;

  const TopLessStudentSuccessState({
    required this.students,
    required this.isTop,
  });

  @override
  List<Object?> get props => [students, isTop];
}

class TopLessStudentEmptyState extends TopLessStudentState {
  final String message;

  const TopLessStudentEmptyState({
    this.message = 'No students found yet',
  });

  @override
  List<Object?> get props => [message];
}

class TopLessStudentErrorState extends TopLessStudentState {
  final String message;

  const TopLessStudentErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
