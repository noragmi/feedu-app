// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskModel _$TaskModelFromJson(Map<String, dynamic> json) => _TaskModel(
  id: json['id'] as String?,
  title: json['task_title'] as String,
  category: $enumDecode(_$TaskCategoryEnumMap, json['task_category']),
  githubUrl: json['github_link'] as String,
  deadline: DateTime.parse(json['deadline'] as String),
  description: json['description'] as String?,
  createdBy: json['instructor_id'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  submissionStatus: $enumDecodeNullable(
    _$SubmissionStatusEnumMap,
    json['submission_status'],
  ),
  submissionRepoUrl: json['submission_repo_url'] as String?,
);

Map<String, dynamic> _$TaskModelToJson(_TaskModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'task_title': instance.title,
      'task_category': _$TaskCategoryEnumMap[instance.category]!,
      'github_link': instance.githubUrl,
      'deadline': instance.deadline.toIso8601String(),
      'description': instance.description,
      'instructor_id': instance.createdBy,
      'created_at': instance.createdAt?.toIso8601String(),
      'submission_status': _$SubmissionStatusEnumMap[instance.submissionStatus],
      'submission_repo_url': instance.submissionRepoUrl,
    };

const _$TaskCategoryEnumMap = {
  TaskCategory.dailyLab: 'dailyLab',
  TaskCategory.weekendProject: 'weekendProject',
  TaskCategory.assignment: 'assignment',
  TaskCategory.capstone: 'capstone',
  TaskCategory.finalProject: 'finalProject',
  TaskCategory.exam: 'exam',
};

const _$SubmissionStatusEnumMap = {
  SubmissionStatus.notAccepted: 'notAccepted',
  SubmissionStatus.accepted: 'accepted',
  SubmissionStatus.submitted: 'submitted',
  SubmissionStatus.missed: 'missed',
};
