import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/student_notifications/domain/use_cases/student_notifications_use_case.dart';
import 'package:feedu/features/student_notifications/presentation/cubit/student_notifications_state.dart';

class StudentNotificationsCubit extends Cubit<StudentNotificationsState> {
  final StudentNotificationsUseCase _studentNotificationsUseCase;

  StudentNotificationsCubit(this._studentNotificationsUseCase) : super(StudentNotificationsInitialState());

  Future<void> getStudentNotificationsMethod() async {
    final result = await _studentNotificationsUseCase.getStudentNotifications();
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
