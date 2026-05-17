import 'package:feedu/features/task_details/domain/entities/task_details_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'task_details_model.freezed.dart';
part 'task_details_model.g.dart';

@freezed
abstract class TaskDetailsModel with _$TaskDetailsModel {
  const factory TaskDetailsModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _TaskDetailsModel;

  factory TaskDetailsModel.fromJson(Map<String, Object?> json) => _$TaskDetailsModelFromJson(json);
}



extension TaskDetailsModelMapper on TaskDetailsModel {
  TaskDetailsEntity toEntity() {
    return TaskDetailsEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
