import 'package:equatable/equatable.dart';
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

  const TaskEntity({
    this.id,
    required this.title,
    required this.category,
    required this.githubUrl,
    required this.deadline,
    this.description,
    this.createdBy,
    this.createdAt,
  });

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
  ];
}
