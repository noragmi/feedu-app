import 'package:equatable/equatable.dart';

abstract class PostGradeState extends Equatable {
  const PostGradeState();

  @override
  List<Object?> get props => [];
}

class PostGradeInitialState extends PostGradeState {}
class PostGradeSuccessState extends PostGradeState {}

class PostGradeErrorState extends PostGradeState {
  final String message;
  const PostGradeErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

