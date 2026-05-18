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
  final bool isEditing;
  final bool isSaving;

  const InstructorSettingsSuccessState({
    required this.instructor,
    this.isEditing = false,
    this.isSaving = false,
  });

  InstructorSettingsSuccessState copyWith({
    InstructorEntity? instructor,
    bool? isEditing,
    bool? isSaving,
  }) {
    return InstructorSettingsSuccessState(
      instructor: instructor ?? this.instructor,
      isEditing: isEditing ?? this.isEditing,
      isSaving: isSaving ?? this.isSaving,
    );
  }

  @override
  List<Object?> get props => [instructor, isEditing, isSaving];
}

class InstructorSettingsErrorState extends InstructorSettingsState {
  final String message;
  const InstructorSettingsErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
