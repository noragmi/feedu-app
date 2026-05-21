import 'package:equatable/equatable.dart';

abstract class CreateClassroomState extends Equatable {
  const CreateClassroomState();

  @override
  List<Object?> get props => [];
}

class CreateClassroomInitialState extends CreateClassroomState {}

class CreateClassroomSubmittingState extends CreateClassroomState {}

class CreateClassroomSuccessState extends CreateClassroomState {}


class CreateClassroomErrorState extends CreateClassroomState {
  final String message;
  const CreateClassroomErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
