import 'package:equatable/equatable.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/entities/grade_student_entity.dart';

abstract class GradeStudentState extends Equatable {
  const GradeStudentState();

  @override
  List<Object?> get props => [];
}

class GradeStudentInitialState extends GradeStudentState {}
//class GradeStudentSuccessState extends GradeStudentState {}

class GradeStudentSuccessState extends GradeStudentState {
  final List<GradeStudentEntity> item;

  const GradeStudentSuccessState({
    required this.item,
  });

  @override
  List<Object?> get props => [item];
}
class GradeStudentErrorState extends GradeStudentState {
  final String message;
  const GradeStudentErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

