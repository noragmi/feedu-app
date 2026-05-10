import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_home/sub/manage_classroom/domain/use_cases/manage_classroom_use_case.dart';
import 'package:feedu/features/instructor_home/sub/manage_classroom/presentation/cubit/manage_classroom_state.dart';

class ManageClassroomCubit extends Cubit<ManageClassroomState> {
  final ManageClassroomUseCase _manageClassroomUseCase;

  ManageClassroomCubit(this._manageClassroomUseCase) : super(ManageClassroomInitialState());

  Future<void> getManageClassroomMethod() async {
    final result = await _manageClassroomUseCase.getManageClassroom();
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
