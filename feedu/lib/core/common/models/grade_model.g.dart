// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grade_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GradeModel _$GradeModelFromJson(Map<String, dynamic> json) => _GradeModel(
  id: json['id'] as String,
  taskId: json['task_id'] as String,
  studentId: json['student_id'] as String,
  gradeTask: (json['grade_task'] as num).toInt(),
  statusGrade: json['status_grade'] as String,
  feedback: json['feedback'] as String?,
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$GradeModelToJson(_GradeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'task_id': instance.taskId,
      'student_id': instance.studentId,
      'grade_task': instance.gradeTask,
      'status_grade': instance.statusGrade,
      'feedback': instance.feedback,
      'updated_at': instance.updatedAt.toIso8601String(),
    };
