import 'package:equatable/equatable.dart';

abstract class PostGradeThirdScreenState extends Equatable {
  const PostGradeThirdScreenState();

  @override
  List<Object?> get props => [];
}

class PostGradeThirdScreenInitialState extends PostGradeThirdScreenState {}

class PostGradeThirdScreenLoadingState extends PostGradeThirdScreenState {}

class PostGradeThirdScreenSuccessState extends PostGradeThirdScreenState {}

class PostGradeThirdScreenErrorState extends PostGradeThirdScreenState {
  final String message;
  const PostGradeThirdScreenErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}
