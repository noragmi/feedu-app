import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_home/domain/use_cases/instructor_home_use_case.dart';
import 'package:feedu/features/instructor_home/presentation/cubit/instructor_home_state.dart';

class InstructorHomeCubit extends Cubit<InstructorHomeState> {
  final InstructorHomeUseCase _instructorHomeUseCase;

  InstructorHomeCubit(this._instructorHomeUseCase) : super(InstructorHomeInitialState());

  Future<void> getInstructorHomeMethod() async {
    final result = await _instructorHomeUseCase.getInstructorHome();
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
