import 'package:equatable/equatable.dart';

abstract class PostGradeFirstScreenState extends Equatable {
  const PostGradeFirstScreenState();

  @override
  List<Object?> get props => [];
}

class PostGradeFirstScreenInitialState extends PostGradeFirstScreenState {}
class PostGradeFirstScreenSuccessState extends PostGradeFirstScreenState {}

class PostGradeFirstScreenErrorState extends PostGradeFirstScreenState {
  final String message;
  const PostGradeFirstScreenErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

