import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/manage_class_room/domain/use_cases/manage_class_room_use_case.dart';
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_state.dart';

class ManageClassRoomCubit extends Cubit<ManageClassRoomState> {
  final ManageClassRoomUseCase _manageClassRoomUseCase;

  ManageClassRoomCubit(this._manageClassRoomUseCase) : super(ManageClassRoomInitialState());

  Future<void> getManageClassRoomMethod() async {
    final result = await _manageClassRoomUseCase.getManageClassRoom();
    result.when(
      (success) {
        //here is when success result
      },
      (whenError) {
       //here is when error result
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}
