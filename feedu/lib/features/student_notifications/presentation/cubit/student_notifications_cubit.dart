import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/student_notifications/domain/entities/student_notifications_entity.dart';
import 'package:feedu/features/student_notifications/domain/use_cases/student_notifications_use_case.dart';
import 'package:feedu/features/student_notifications/presentation/cubit/student_notifications_state.dart';

class StudentNotificationsCubit extends Cubit<StudentNotificationsState> {
  final StudentNotificationsUseCase _useCase;

  StudentNotificationsCubit(this._useCase)
    : super(const StudentNotificationsInitialState());

  Future<void> getNotifications() async {
    emit(const StudentNotificationsLoadingState());

    final result = await _useCase.getStudentNotifications();

    result.when(
      (notifications) {
        emit(StudentNotificationsSuccessState(notifications));
      },
      (failure) {
        emit(StudentNotificationsErrorState(failure.toString()));
      },
    );
  }

  Future<void> markAsRead(String notificationId) async {
    final currentState = state;

    if (currentState is StudentNotificationsSuccessState) {
      final updated = currentState.notifications.map((n) {
        if (n.id == notificationId) {
          return StudentNotificationsEntity(
            id: n.id,
            userId: n.userId,
            title: n.title,
            body: n.body,
            type: n.type,
            relatedId: n.relatedId,
            isRead: true,
            createdAt: n.createdAt,
          );
        }
        return n;
      }).toList();

      emit(StudentNotificationsSuccessState(updated));
    }

    await _useCase.markAsRead(notificationId);
  }
}
