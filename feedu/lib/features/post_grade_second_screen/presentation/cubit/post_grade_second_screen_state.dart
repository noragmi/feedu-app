import 'package:equatable/equatable.dart';

abstract class PostGradeSecondScreenState extends Equatable {
  const PostGradeSecondScreenState();

  @override
  List<Object?> get props => [];
}

class PostGradeSecondScreenInitialState extends PostGradeSecondScreenState {}
class PostGradeSecondScreenSuccessState extends PostGradeSecondScreenState {}

class PostGradeSecondScreenErrorState extends PostGradeSecondScreenState {
  final String message;
  const PostGradeSecondScreenErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

