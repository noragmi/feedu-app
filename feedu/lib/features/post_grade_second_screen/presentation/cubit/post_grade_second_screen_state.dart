import 'package:equatable/equatable.dart';
import 'package:feedu/core/common/entities/submission_entity.dart';

abstract class PostGradeSecondScreenState extends Equatable {
  const PostGradeSecondScreenState();

  @override
  List<Object?> get props => [];
}

class PostGradeSecondScreenInitialState extends PostGradeSecondScreenState {}

class PostGradeSecondScreenLoadingState extends PostGradeSecondScreenState {}

class PostGradeSecondScreenLoadedState extends PostGradeSecondScreenState {
  final List<SubmissionEntity> submissions;

  const PostGradeSecondScreenLoadedState({required this.submissions});
}

class PostGradeSecondScreenErrorState extends PostGradeSecondScreenState {
  final String message;
  const PostGradeSecondScreenErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}
