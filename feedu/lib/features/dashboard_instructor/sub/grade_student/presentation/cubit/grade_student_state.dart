import 'package:equatable/equatable.dart';

abstract class GradeStudentState extends Equatable {
  const GradeStudentState();

  @override
  List<Object?> get props => [];
}

class GradeStudentInitialState extends GradeStudentState {}
class GradeStudentSuccessState extends GradeStudentState {}

class GradeStudentErrorState extends GradeStudentState {
  final String message;
  const GradeStudentErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

