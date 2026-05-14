import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/use_cases/create_classroom_use_case.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/cubit/create_classroom_state.dart';

class CreateClassroomCubit extends Cubit<CreateClassroomState> {
  final CreateClassroomUseCase _createClassroomUseCase;

  CreateClassroomCubit(this._createClassroomUseCase) : super(CreateClassroomInitialState());

  Future<void> getCreateClassroomMethod() async {
    final result = await _createClassroomUseCase.getCreateClassroom();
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
