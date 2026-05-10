import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_notifications/domain/use_cases/instructor_notifications_use_case.dart';
import 'package:feedu/features/instructor_notifications/presentation/cubit/instructor_notifications_state.dart';

class InstructorNotificationsCubit extends Cubit<InstructorNotificationsState> {
  final InstructorNotificationsUseCase _instructorNotificationsUseCase;

  InstructorNotificationsCubit(this._instructorNotificationsUseCase) : super(InstructorNotificationsInitialState());

  Future<void> getInstructorNotificationsMethod() async {
    final result = await _instructorNotificationsUseCase.getInstructorNotifications();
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
