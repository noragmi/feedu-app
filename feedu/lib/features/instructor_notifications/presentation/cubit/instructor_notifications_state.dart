import 'package:equatable/equatable.dart';

abstract class InstructorNotificationsState extends Equatable {
  const InstructorNotificationsState();

  @override
  List<Object?> get props => [];
}

class InstructorNotificationsInitialState extends InstructorNotificationsState {}
class InstructorNotificationsSuccessState extends InstructorNotificationsState {}

class InstructorNotificationsErrorState extends InstructorNotificationsState {
  final String message;
  const InstructorNotificationsErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

