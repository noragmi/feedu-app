import 'package:equatable/equatable.dart';
import 'package:feedu/features/instructor_notifications/domain/entities/instructor_notifications_entity.dart';

abstract class InstructorNotificationsState extends Equatable {
  const InstructorNotificationsState();

  @override
  List<Object?> get props => [];
}

class InstructorNotificationsInitialState extends InstructorNotificationsState {
  const InstructorNotificationsInitialState();
}

class InstructorNotificationsLoadingState extends InstructorNotificationsState {
  const InstructorNotificationsLoadingState();
}

class InstructorNotificationsSuccessState extends InstructorNotificationsState {
  final List<InstructorNotificationsEntity> notifications;

  const InstructorNotificationsSuccessState(this.notifications);

  @override
  List<Object?> get props => [notifications];
}

class InstructorNotificationsErrorState extends InstructorNotificationsState {
  final String message;

  const InstructorNotificationsErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
