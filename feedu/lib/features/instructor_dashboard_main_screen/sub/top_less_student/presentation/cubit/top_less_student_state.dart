import 'package:equatable/equatable.dart';
import '../../domain/entities/top_less_student_entity.dart';

abstract class TopLessStudentState extends Equatable {
  const TopLessStudentState();

  @override
  List<Object?> get props => [];
}

class TopLessStudentInitialState extends TopLessStudentState {}

class TopLessStudentLoadingState extends TopLessStudentState {}

class TopLessStudentSuccessState extends TopLessStudentState {
  final List<TopLessStudentEntity> students;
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
/*
abstract class TopLessStudentState extends Equatable {
  const TopLessStudentState();

  @override
  List<Object?> get props => [];
}
class TopLessStudentLoadingState extends TopLessStudentState{}
class TopLessStudentInitialState extends TopLessStudentState {}
class TopLessStudentSuccessState extends TopLessStudentState {



}

class TopLessStudentErrorState extends TopLessStudentState {
  final String message;
  const TopLessStudentErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

*/