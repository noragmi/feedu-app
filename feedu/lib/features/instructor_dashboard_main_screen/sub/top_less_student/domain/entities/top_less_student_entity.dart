import 'package:equatable/equatable.dart';

class TopLessStudentEntity extends Equatable {
  final int id;
  final String firstName;
  final String lastName;
  final int grade;
  final String status;

  const TopLessStudentEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.grade,
    required this.status,
  });

  @override
  List<Object?> get props => [firstName, lastName, id];
}
