import 'package:equatable/equatable.dart';
import 'package:feedu/core/common/entities/active_student_entity.dart';

abstract class PostGradeFirstScreenState extends Equatable {
  const PostGradeFirstScreenState();

  @override
  List<Object?> get props => [];
}

class PostGradeFirstScreenInitialState extends PostGradeFirstScreenState {}

class PostGradeFirstScreenLoadingState extends PostGradeFirstScreenState {}

class PostGradeFirstScreenLoadedState extends PostGradeFirstScreenState {
  final List<ActiveStudentEntity> enrolledStudents;

  const PostGradeFirstScreenLoadedState({required this.enrolledStudents});
  @override
  List<Object?> get props => [enrolledStudents];
}

class PostGradeFirstScreenErrorState extends PostGradeFirstScreenState {
  final String message;
  const PostGradeFirstScreenErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}
