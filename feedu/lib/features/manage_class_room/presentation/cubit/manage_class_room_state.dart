import 'package:equatable/equatable.dart';

abstract class ManageClassRoomState extends Equatable {
  const ManageClassRoomState();

  @override
  List<Object?> get props => [];
}

class ManageClassRoomInitialState extends ManageClassRoomState {}
class ManageClassRoomSuccessState extends ManageClassRoomState {}

class ManageClassRoomErrorState extends ManageClassRoomState {
  final String message;
  const ManageClassRoomErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

