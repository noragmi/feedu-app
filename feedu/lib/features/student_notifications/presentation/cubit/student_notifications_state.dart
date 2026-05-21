import 'package:equatable/equatable.dart';
import 'package:feedu/features/student_notifications/domain/entities/student_notifications_entity.dart';

abstract class StudentNotificationsState extends Equatable {
  const StudentNotificationsState();

  @override
  List<Object?> get props => [];
}

class StudentNotificationsInitialState extends StudentNotificationsState {
  const StudentNotificationsInitialState();
}

class StudentNotificationsLoadingState extends StudentNotificationsState {
  const StudentNotificationsLoadingState();
}

class StudentNotificationsSuccessState extends StudentNotificationsState {
  final List<StudentNotificationsEntity> notifications;

  const StudentNotificationsSuccessState(this.notifications);

  @override
  List<Object?> get props => [notifications];
}

class StudentNotificationsErrorState extends StudentNotificationsState {
  final String message;

  const StudentNotificationsErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
