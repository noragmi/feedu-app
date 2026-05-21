import 'package:equatable/equatable.dart';

class PerformanceEntity extends Equatable {
  final String studentId;
  final String firstName;
  final String lastName;
  final String email;
  final num totalGrade;
  final int gradedTasksCount;
  final double averageGrade;

  const PerformanceEntity({
    required this.studentId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.totalGrade,
    required this.gradedTasksCount,
    required this.averageGrade,
  });

  String get fullName => '$firstName $lastName';

  @override
  List<Object?> get props => [
        studentId,
        firstName,
        lastName,
        email,
        totalGrade,
        gradedTasksCount,
        averageGrade,
      ];
}