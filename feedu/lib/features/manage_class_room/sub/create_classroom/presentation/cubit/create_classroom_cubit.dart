import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/entities/create_classroom_entity.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/use_cases/create_classroom_use_case.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/cubit/create_classroom_state.dart';

@injectable
class CreateClassroomCubit extends Cubit<CreateClassroomState> {
  final CreateClassroomUseCase _createClassroomUseCase;

  CreateClassroomCubit(this._createClassroomUseCase)
    : super(CreateClassroomInitialState());

  Future<void> submit({
    required String name,
    required String description,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    emit(CreateClassroomSubmittingState());

    final entity = CreateClassroomEntity(
      name: name,
      description: description,
      startDate: startDate,
      endDate: endDate,
    );

    final result = await _createClassroomUseCase.createClassroom(entity);
    result.when(
      (success) => emit(CreateClassroomSuccessState()),
      (failure) => emit(CreateClassroomErrorState(message: failure.message)),
    );
  }
}
