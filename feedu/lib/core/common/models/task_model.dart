import 'package:feedu/core/common/enums/submission_status.dart';
import 'package:feedu/core/common/enums/task_category.dart';
import 'package:feedu/core/common/entities/task_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'task_model.freezed.dart';
part 'task_model.g.dart';

@freezed
abstract class TaskModel with _$TaskModel {
  const factory TaskModel({
    String? id,
    @JsonKey(name: 'task_title') required String title,
    @JsonKey(name: 'task_category') required TaskCategory category,
    @JsonKey(name: 'github_link') required String githubUrl,
    required DateTime deadline,
    String? description,
    @JsonKey(name: 'instructor_id') String? createdBy,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'submission_status') SubmissionStatus? submissionStatus,
    @JsonKey(name: 'submission_repo_url') String? submissionRepoUrl,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, Object?> json) =>
      _$TaskModelFromJson(json);
}

extension TaskModelMapper on TaskModel {
  TaskEntity toEntity() {
    return TaskEntity(
      id: id,
      title: title,
      category: category,
      githubUrl: githubUrl,
      deadline: deadline,
      description: description,
      createdBy: createdBy,
      createdAt: createdAt,
      rawStatus: submissionStatus,
      submissionRepoUrl: submissionRepoUrl
    );
  }
}
