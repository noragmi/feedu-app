import 'package:equatable/equatable.dart';

abstract class StudentNotificationsState extends Equatable {
  const StudentNotificationsState();

  @override
  List<Object?> get props => [];
}

class StudentNotificationsInitialState extends StudentNotificationsState {}
class StudentNotificationsSuccessState extends StudentNotificationsState {}

class StudentNotificationsErrorState extends StudentNotificationsState {
  final String message;
  const StudentNotificationsErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

