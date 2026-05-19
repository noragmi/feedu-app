import 'package:equatable/equatable.dart';
import 'package:feedu/features/student_settings/domain/entities/student_entity.dart';

abstract class StudentSettingsState extends Equatable {
  const StudentSettingsState();

  @override
  List<Object?> get props => [];
}

class StudentSettingsInitialState extends StudentSettingsState {}

class StudentSettingsLoadingState extends StudentSettingsState {}

class StudentSettingsSuccessState extends StudentSettingsState {
  final StudentEntity student;
  final bool isEditing;
  final bool isSaving;

  const StudentSettingsSuccessState({
    required this.student,
    this.isEditing = false,
    this.isSaving = false,
  });

  StudentSettingsSuccessState copyWith({
    StudentEntity? student,
    bool? isEditing,
    bool? isSaving,
  }) {
    return StudentSettingsSuccessState(
      student: student ?? this.student,
      isEditing: isEditing ?? this.isEditing,
      isSaving: isSaving ?? this.isSaving,
    );
  }

  @override
  List<Object?> get props => [student, isEditing, isSaving];
}

class StudentSettingsErrorState extends StudentSettingsState {
  final String message;

  const StudentSettingsErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
