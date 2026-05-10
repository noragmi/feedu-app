import 'package:equatable/equatable.dart';

abstract class ManageClassroomState extends Equatable {
  const ManageClassroomState();

  @override
  List<Object?> get props => [];
}

class ManageClassroomInitialState extends ManageClassroomState {}
class ManageClassroomSuccessState extends ManageClassroomState {}

class ManageClassroomErrorState extends ManageClassroomState {
  final String message;
  const ManageClassroomErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

