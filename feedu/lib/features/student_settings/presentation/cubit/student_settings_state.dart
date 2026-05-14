import 'package:equatable/equatable.dart';

abstract class StudentSettingsState extends Equatable {
  const StudentSettingsState();

  @override
  List<Object?> get props => [];
}

class StudentSettingsInitialState extends StudentSettingsState {}
class StudentSettingsSuccessState extends StudentSettingsState {}

class StudentSettingsErrorState extends StudentSettingsState {
  final String message;
  const StudentSettingsErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

