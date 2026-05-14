import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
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
}
