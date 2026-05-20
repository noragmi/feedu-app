import 'package:feedu/core/common/entities/grade_entity.dart';
import 'package:feedu/core/common/entities/submission_entity.dart';
import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:feedu/core/common/models/grade_model.dart';
import 'package:feedu/core/common/models/task_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'submission_model.freezed.dart';
part 'submission_model.g.dart';

@freezed
abstract class SubmissionModel with _$SubmissionModel {
  const factory SubmissionModel({
    required String id,
    @JsonKey(name: 'task_id') required String taskId,
    @JsonKey(name: 'student_id') required String studentId,
    required String status,
    @JsonKey(name: 'submission_repo_url') String? submissionRepoUrl,
    @JsonKey(name: 'accepted_at') DateTime? acceptedAt,
    @JsonKey(name: 'submitted_at') DateTime? submittedAt,
    @JsonKey(name: 'task') Map<String, dynamic>? task,
    @JsonKey(name: 'grade') Map<String, dynamic>? grade,
  }) = _SubmissionModel;

  factory SubmissionModel.fromJson(Map<String, dynamic> json) =>
      _$SubmissionModelFromJson(json);
}

extension SubmissionModelMapper on SubmissionModel {
  //For Null Safety map nested task if it exists
  TaskEntity? get taskEntity => task != null
      ? TaskModel.fromJson(Map<String, dynamic>.from(task!)).toEntity()
      : null;

  //For Null Safety map nested grade if it exists
  GradeEntity? get gradeEntity => grade != null
      ? GradeModel.fromJson(Map<String, dynamic>.from(grade!)).toEntity()
      : null;

  SubmissionEntity toEntity() {
    return SubmissionEntity(
      id: id,
      taskId: taskId,
      studentId: studentId,
      status: status,
      submissionRepoUrl: submissionRepoUrl,
      acceptedAt: acceptedAt,
      submittedAt: acceptedAt,
      task: taskEntity,
      grade: gradeEntity,
    );
  }
}
