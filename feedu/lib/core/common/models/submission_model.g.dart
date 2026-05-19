// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submission_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubmissionModel _$SubmissionModelFromJson(Map<String, dynamic> json) =>
    _SubmissionModel(
      id: json['id'] as String,
      taskId: json['task_id'] as String,
      studentId: json['student_id'] as String,
      status: json['status'] as String,
      submissionRepoUrl: json['submission_repo_url'] as String?,
      acceptedAt: json['accepted_at'] == null
          ? null
          : DateTime.parse(json['accepted_at'] as String),
      submittedAt: json['submitted_at'] == null
          ? null
          : DateTime.parse(json['submitted_at'] as String),
      task: json['task'] as Map<String, dynamic>?,
      grade: json['grade'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$SubmissionModelToJson(_SubmissionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'task_id': instance.taskId,
      'student_id': instance.studentId,
      'status': instance.status,
      'submission_repo_url': instance.submissionRepoUrl,
      'accepted_at': instance.acceptedAt?.toIso8601String(),
      'submitted_at': instance.submittedAt?.toIso8601String(),
      'task': instance.task,
      'grade': instance.grade,
    };
