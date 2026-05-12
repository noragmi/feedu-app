import 'package:equatable/equatable.dart';

abstract class InstructorSettingsState extends Equatable {
  const InstructorSettingsState();

  @override
  List<Object?> get props => [];
}

class InstructorSettingsInitialState extends InstructorSettingsState {}
class InstructorSettingsSuccessState extends InstructorSettingsState {}

class InstructorSettingsErrorState extends InstructorSettingsState {
  final String message;
  const InstructorSettingsErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

