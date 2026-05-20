// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentDashboardInstructorModel _$StudentDashboardInstructorModelFromJson(
  Map<String, dynamic> json,
) => _StudentDashboardInstructorModel(
  studentId: json['student_id'] as String,
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String,
  email: json['email'] as String,
  bootcampId: json['bootcamp_id'] as String?,
  bootcampName: json['bootcamp_name'] as String?,
  taskId: json['task_id'] as String?,
  taskTitle: json['task_title'] as String?,
  taskCategory: json['task_category'] as String?,
  deadline: json['deadline'] == null
      ? null
      : DateTime.parse(json['deadline'] as String),
  submissionStatus: json['submission_status'] as String?,
  submissionRepoUrl: json['submission_repo_url'] as String?,
  submittedAt: json['submitted_at'] == null
      ? null
      : DateTime.parse(json['submitted_at'] as String),
  acceptedAt: json['accepted_at'] == null
      ? null
      : DateTime.parse(json['accepted_at'] as String),
  gradeTask: json['grade_task'] as num?,
  statusGrade: json['status_grade'] as String?,
  feedback: json['feedback'] as String?,
  gradeUpdatedAt: json['grade_updated_at'] == null
      ? null
      : DateTime.parse(json['grade_updated_at'] as String),
);

Map<String, dynamic> _$StudentDashboardInstructorModelToJson(
  _StudentDashboardInstructorModel instance,
) => <String, dynamic>{
  'student_id': instance.studentId,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'email': instance.email,
  'bootcamp_id': instance.bootcampId,
  'bootcamp_name': instance.bootcampName,
  'task_id': instance.taskId,
  'task_title': instance.taskTitle,
  'task_category': instance.taskCategory,
  'deadline': instance.deadline?.toIso8601String(),
  'submission_status': instance.submissionStatus,
  'submission_repo_url': instance.submissionRepoUrl,
  'submitted_at': instance.submittedAt?.toIso8601String(),
  'accepted_at': instance.acceptedAt?.toIso8601String(),
  'grade_task': instance.gradeTask,
  'status_grade': instance.statusGrade,
  'feedback': instance.feedback,
  'grade_updated_at': instance.gradeUpdatedAt?.toIso8601String(),
};
