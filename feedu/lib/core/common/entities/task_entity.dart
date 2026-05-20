import 'package:equatable/equatable.dart';
import 'package:feedu/core/common/enums/submission_status.dart';
import 'package:feedu/core/common/enums/task_category.dart';

class TaskEntity extends Equatable {
  final String? id;
  final String title;
  final TaskCategory category;
  final String githubUrl;
  final DateTime deadline;
  final String? description;
  final String? createdBy;
  final DateTime? createdAt;
  final SubmissionStatus? rawStatus;
  final String? submissionRepoUrl;

  const TaskEntity({
    this.id,
    required this.title,
    required this.category,
    required this.githubUrl,
    required this.deadline,
    this.description,
    this.createdBy,
    this.createdAt,
    this.rawStatus,
    this.submissionRepoUrl,
  });

  SubmissionStatus get displayStatus {
    if (rawStatus == .submitted) {
      return .submitted;
    }
    if (deadline.isBefore(DateTime.now())) {
      return .missed;
    }
    return rawStatus ?? SubmissionStatus.notAccepted;
  }

  bool get isDeadLinePassed => deadline.isBefore(DateTime.now());

  @override
  List<Object?> get props => [
    id,
    title,
    category,
    githubUrl,
    deadline,
    description,
    createdBy,
    createdAt,
    rawStatus,
    submissionRepoUrl,
  ];
}
