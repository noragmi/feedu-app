import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_notifications/domain/entities/instructor_notifications_entity.dart';
import 'package:feedu/features/instructor_notifications/domain/use_cases/instructor_notifications_use_case.dart';
import 'package:feedu/features/instructor_notifications/presentation/cubit/instructor_notifications_state.dart';

class InstructorNotificationsCubit extends Cubit<InstructorNotificationsState> {
  final InstructorNotificationsUseCase _useCase;

  InstructorNotificationsCubit(this._useCase)
    : super(const InstructorNotificationsInitialState());

  // 🔹 جلب الإشعارات
  Future<void> getNotifications() async {
    emit(const InstructorNotificationsLoadingState());

    final result = await _useCase.getInstructorNotifications();

    result.when(
      (notifications) {
        emit(InstructorNotificationsSuccessState(notifications));
      },
      (failure) {
        emit(InstructorNotificationsErrorState(failure.toString()));
      },
    );
  }

  Future<void> markAsRead(String notificationId) async {
    final currentState = state;

    if (currentState is InstructorNotificationsSuccessState) {
      final updated = currentState.notifications.map((n) {
        if (n.id == notificationId) {
          return InstructorNotificationsEntity(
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

      emit(InstructorNotificationsSuccessState(updated));
    }

    await _useCase.markAsRead(notificationId);
  }
}
