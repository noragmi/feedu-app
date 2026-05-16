import 'package:feedu/core/common/enums/task_category.dart';
import 'package:feedu/features/post_task_screen/domain/entities/post_task_screen_entity.dart';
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
    );
  }
}
