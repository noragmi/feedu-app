import 'package:equatable/equatable.dart';

abstract class NavigationScreenState extends Equatable {
  const NavigationScreenState();

  @override
  List<Object?> get props => [];
}

class NavigationScreenInitialState extends NavigationScreenState {}
class NavigationScreenSuccessState extends NavigationScreenState {}

class NavigationScreenErrorState extends NavigationScreenState {
  final String message;
  const NavigationScreenErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

