// lib/features/student_home/domain/entities/active_student_entity.dart
import 'package:equatable/equatable.dart';

class ActiveStudentEntity extends Equatable {
  final String id;
  final String firstName;
  final String lastName;
  final String? email;
  final String? github;

  const ActiveStudentEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.email,
    this.github,
  });

  String get initials {
    final String first = (firstName.isNotEmpty ? firstName[0] : '');
    final String last = (lastName.isNotEmpty ? lastName[0] : '');
    return (first + last).toUpperCase();
  }

  String get fullName {
    final String f = firstName.trim();
    final String l = lastName.trim();
    if (f.isEmpty && l.isEmpty) return '';
    if (f.isEmpty) return l;
    if (l.isEmpty) return f;
    return '$f $l';
  }

  @override
  List<Object?> get props => [id, firstName, lastName, email, github];
}
