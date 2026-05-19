import 'package:equatable/equatable.dart';
import 'package:feedu/features/manage_class_room/domain/entities/classroom_entity.dart';

abstract class ManageClassRoomState extends Equatable {
  const ManageClassRoomState();

  @override
  List<Object?> get props => [];
}

class ManageClassRoomInitialState extends ManageClassRoomState {}

class ManageClassRoomLoadingState extends ManageClassRoomState {}

class ManageClassRoomSuccessState extends ManageClassRoomState {
  final List<ClassroomEntity> classrooms;
  const ManageClassRoomSuccessState({required this.classrooms});

  @override
  List<Object?> get props => [classrooms];
}

class ManageClassRoomErrorState extends ManageClassRoomState {
  final String message;
  const ManageClassRoomErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
