import 'package:feedu/features/instructor_home/sub/post_alert/domain/entities/post_alert_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'post_alert_model.freezed.dart';
part 'post_alert_model.g.dart';

@freezed
abstract class PostAlertModel with _$PostAlertModel {
  const factory PostAlertModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _PostAlertModel;

  factory PostAlertModel.fromJson(Map<String, Object?> json) => _$PostAlertModelFromJson(json);
}



extension PostAlertModelMapper on PostAlertModel {
  PostAlertEntity toEntity() {
    return PostAlertEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
