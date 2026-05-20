import 'package:equatable/equatable.dart';

class StudentDashboardInstructorEntity extends Equatable {
  final String studentId;
  final String firstName;
  final String lastName;
  final String email;
 

  final String? bootcampId;
  final String? bootcampName;

  final String? taskId;
  final String? taskTitle;
  final String? taskCategory;
  final DateTime? deadline;

  final String? submissionStatus;
  final String? submissionRepoUrl;
  final DateTime? submittedAt;
  final DateTime? acceptedAt;

  final num? gradeTask;
  final String? statusGrade;
  final String? feedback;
  final DateTime? gradeUpdatedAt;
//gut
  const StudentDashboardInstructorEntity({
    required this.studentId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.bootcampId,
    required this.bootcampName,
    required this.taskId,
    required this.taskTitle,
    required this.taskCategory,
    required this.deadline,
    required this.submissionStatus,
    required this.submissionRepoUrl,
    required this.submittedAt,
    required this.acceptedAt,
    required this.gradeTask,
    required this.statusGrade,
    required this.feedback,
    required this.gradeUpdatedAt,
  });

  String get fullName => '$firstName $lastName';

  @override
  List<Object?> get props => [
        studentId,
        firstName,
        lastName,
        email,
        bootcampId,
        bootcampName,
        taskId,
        taskTitle,
        taskCategory,
        deadline,
        submissionStatus,
        submissionRepoUrl,
        submittedAt,
        acceptedAt,
        gradeTask,
        statusGrade,
        feedback,
        gradeUpdatedAt,
      ];
}