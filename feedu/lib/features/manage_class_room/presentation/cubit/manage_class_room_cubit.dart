import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/features/manage_class_room/domain/entities/classroom_entity.dart';
import 'package:feedu/features/manage_class_room/domain/use_cases/classroom_use_case.dart';
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_state.dart';

@injectable
class ManageClassRoomCubit extends Cubit<ManageClassRoomState> {
  final ClassroomUseCase _classroomUseCase;

  ManageClassRoomCubit(this._classroomUseCase)
    : super(ManageClassRoomInitialState());

  Future<void> getClassrooms() async {
    emit(ManageClassRoomLoadingState());
    final result = await _classroomUseCase.getClassrooms();
    result.when(
      (classrooms) {
        emit(ManageClassRoomSuccessState(classrooms: classrooms));
      },
      (failure) {
        emit(ManageClassRoomErrorState(message: failure.message));
      },
    );
  }

  Future<void> deleteClassroom(String id) async {
    final result = await _classroomUseCase.deleteClassroom(id);
    result.when(
      (success) {
        getClassrooms();
      },
      (failure) {
        emit(ManageClassRoomErrorState(message: failure.message));
      },
    );
  }

  Future<void> updateClassroom(ClassroomEntity entity) async {
    final result = await _classroomUseCase.updateClassroom(entity);
    result.when(
      (success) {
        getClassrooms();
      },
      (failure) {
        emit(ManageClassRoomErrorState(message: failure.message));
      },
    );
  }
}
