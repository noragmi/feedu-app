import 'package:equatable/equatable.dart';
import 'package:feedu/features/instructor_settings/domain/entities/instructor_entity.dart';

abstract class InstructorSettingsState extends Equatable {
  const InstructorSettingsState();

  @override
  List<Object?> get props => [];
}

class InstructorSettingsInitialState extends InstructorSettingsState {}

class InstructorSettingsLoadingState extends InstructorSettingsState {}

class InstructorSettingsSuccessState extends InstructorSettingsState {
  final InstructorEntity instructor;
  const InstructorSettingsSuccessState({required this.instructor});

  @override
  List<Object?> get props => [instructor];
}

class InstructorSettingsErrorState extends InstructorSettingsState {
  final String message;
  const InstructorSettingsErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
