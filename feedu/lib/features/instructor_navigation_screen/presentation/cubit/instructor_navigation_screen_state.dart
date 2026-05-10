import 'package:equatable/equatable.dart';

abstract class InstructorNavigationScreenState extends Equatable {
  const InstructorNavigationScreenState();

  @override
  List<Object?> get props => [];
}

class NavigationScreenInitialState extends InstructorNavigationScreenState {}
class NavigationScreenSuccessState extends InstructorNavigationScreenState {}

class NavigationScreenErrorState extends InstructorNavigationScreenState {
  final String message;
  const NavigationScreenErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

