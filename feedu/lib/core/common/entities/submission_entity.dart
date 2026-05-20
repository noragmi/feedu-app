import 'package:equatable/equatable.dart';
import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/common/entities/grade_entity.dart';

class SubmissionEntity extends Equatable {
  final String id;
  final String taskId;
  final String studentId;
  final String status;
  final String? submissionRepoUrl;
  final DateTime? acceptedAt;
  final DateTime? submittedAt;
  final TaskEntity? task;
  final GradeEntity? grade;

  const SubmissionEntity({
    required this.id,
    required this.taskId,
    required this.studentId,
    required this.status,
    this.submissionRepoUrl,
    this.acceptedAt,
    this.submittedAt,
    this.task,
    this.grade,
  });

  @override
  List<Object?> get props => [
    id,
    taskId,
    studentId,
    status,
    submissionRepoUrl,
    acceptedAt,
    submittedAt,
    task,
    grade,
  ];
}

class PostGradeSecondScreenEntity extends Equatable {
  final List<SubmissionEntity> submissions;

  const PostGradeSecondScreenEntity({required this.submissions});

  @override
  List<Object?> get props => [submissions];
}
