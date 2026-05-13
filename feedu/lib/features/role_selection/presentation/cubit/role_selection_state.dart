import 'package:equatable/equatable.dart';

abstract class RoleSelectionState extends Equatable {
  const RoleSelectionState();

  @override
  List<Object?> get props => [];
}

class RoleSelectionInitialState extends RoleSelectionState {}
class RoleSelectionSuccessState extends RoleSelectionState {}

class RoleSelectionErrorState extends RoleSelectionState {
  final String message;
  const RoleSelectionErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

