
import 'package:equatable/equatable.dart';
import 'package:feedu/core/common/entities/student_dashboard_entity.dart';

class StudentRankItem extends Equatable {
  final String studentId;
  final String firstName;
  final String lastName;
  final String email;
  final int averageGrade;
  final int tasksCount;
  final String status;

  const StudentRankItem({
    required this.studentId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.averageGrade,
    required this.tasksCount,
    required this.status,
  });

  String get fullName => '$firstName $lastName';

  factory StudentRankItem.fromDashboardRows(
    List<StudentDashboardInstructorEntity> rows,
  ) {
    final firstRow = rows.first;

    final grades = rows
        .where((row) => row.gradeTask != null)
        .map((row) => row.gradeTask!)
        .toList();

    final average = grades.isEmpty
        ? 0
        : (grades.reduce((a, b) => a + b) / grades.length).round();

    return StudentRankItem(
      studentId: firstRow.studentId,
      firstName: firstRow.firstName,
      lastName: firstRow.lastName,
      email: firstRow.email,
      averageGrade: average,
      tasksCount: grades.length,
      status: average >= 60 ? 'Passed' : 'Needs Support',
    );
  }

  @override
  List<Object?> get props => [
        studentId,
        firstName,
        lastName,
        email,
        averageGrade,
        tasksCount,
        status,
      ];
}

