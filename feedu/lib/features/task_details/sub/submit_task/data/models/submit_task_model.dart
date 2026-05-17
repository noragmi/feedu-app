import 'package:feedu/features/task_details/sub/submit_task/domain/entities/submit_task_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'submit_task_model.freezed.dart';
part 'submit_task_model.g.dart';

@freezed
abstract class SubmitTaskModel with _$SubmitTaskModel {
  const factory SubmitTaskModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _SubmitTaskModel;

  factory SubmitTaskModel.fromJson(Map<String, Object?> json) => _$SubmitTaskModelFromJson(json);
}



extension SubmitTaskModelMapper on SubmitTaskModel {
  SubmitTaskEntity toEntity() {
    return SubmitTaskEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
