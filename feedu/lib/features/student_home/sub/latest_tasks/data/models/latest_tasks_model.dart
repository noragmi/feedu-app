import 'package:feedu/features/student_home/sub/latest_tasks/domain/entities/latest_tasks_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'latest_tasks_model.freezed.dart';
part 'latest_tasks_model.g.dart';

@freezed
abstract class LatestTasksModel with _$LatestTasksModel {
  const factory LatestTasksModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _LatestTasksModel;

  factory LatestTasksModel.fromJson(Map<String, Object?> json) => _$LatestTasksModelFromJson(json);
}



extension LatestTasksModelMapper on LatestTasksModel {
  LatestTasksEntity toEntity() {
    return LatestTasksEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
