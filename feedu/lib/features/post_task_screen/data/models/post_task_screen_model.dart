import 'package:feedu/features/post_task_screen/domain/entities/post_task_screen_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'post_task_screen_model.freezed.dart';
part 'post_task_screen_model.g.dart';

@freezed
abstract class PostTaskScreenModel with _$PostTaskScreenModel {
  const factory PostTaskScreenModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _PostTaskScreenModel;

  factory PostTaskScreenModel.fromJson(Map<String, Object?> json) => _$PostTaskScreenModelFromJson(json);
}



extension PostTaskScreenModelMapper on PostTaskScreenModel {
  PostTaskScreenEntity toEntity() {
    return PostTaskScreenEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
