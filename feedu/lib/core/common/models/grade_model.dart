import 'package:feedu/core/common/entities/grade_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'grade_model.freezed.dart';
part 'grade_model.g.dart';

@freezed
abstract class GradeModel with _$GradeModel {
  const factory GradeModel({
    required String id,
    @JsonKey(name: 'task_id') required String taskId,
    @JsonKey(name: 'student_id') required String studentId,
    @JsonKey(name: 'grade_task') required int gradeTask,
    @JsonKey(name: 'status_grade') required String statusGrade,
    String? feedback,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _GradeModel;

  factory GradeModel.fromJson(Map<String, Object?> json) =>
      _$GradeModelFromJson(json);
}

extension GradeModelMapper on GradeModel {
  GradeEntity toEntity() {
    return GradeEntity(
      id: id,
      taskId: taskId,
      studentId: studentId,
      gradeTask: gradeTask,
      statusGrade: statusGrade,
      feedback: feedback,
      updatedAt: updatedAt,
    );
  }
}