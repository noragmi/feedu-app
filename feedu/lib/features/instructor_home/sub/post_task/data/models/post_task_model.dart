import 'package:feedu/features/instructor_home/sub/post_task/domain/entities/post_task_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'post_task_model.freezed.dart';
part 'post_task_model.g.dart';

@freezed
abstract class PostTaskModel with _$PostTaskModel {
  const factory PostTaskModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _PostTaskModel;

  factory PostTaskModel.fromJson(Map<String, Object?> json) => _$PostTaskModelFromJson(json);
}



extension PostTaskModelMapper on PostTaskModel {
  PostTaskEntity toEntity() {
    return PostTaskEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
