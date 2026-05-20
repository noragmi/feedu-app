import 'package:feedu/features/all_tasks/domain/entities/all_tasks_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'all_tasks_model.freezed.dart';
part 'all_tasks_model.g.dart';

@freezed
abstract class AllTasksModel with _$AllTasksModel {
  const factory AllTasksModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _AllTasksModel;

  factory AllTasksModel.fromJson(Map<String, Object?> json) => _$AllTasksModelFromJson(json);
}



extension AllTasksModelMapper on AllTasksModel {
  AllTasksEntity toEntity() {
    return AllTasksEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
