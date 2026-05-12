import 'package:feedu/features/post_grade_third_screen/domain/entities/post_grade_third_screen_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'post_grade_third_screen_model.freezed.dart';
part 'post_grade_third_screen_model.g.dart';

@freezed
abstract class PostGradeThirdScreenModel with _$PostGradeThirdScreenModel {
  const factory PostGradeThirdScreenModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _PostGradeThirdScreenModel;

  factory PostGradeThirdScreenModel.fromJson(Map<String, Object?> json) => _$PostGradeThirdScreenModelFromJson(json);
}



extension PostGradeThirdScreenModelMapper on PostGradeThirdScreenModel {
  PostGradeThirdScreenEntity toEntity() {
    return PostGradeThirdScreenEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
