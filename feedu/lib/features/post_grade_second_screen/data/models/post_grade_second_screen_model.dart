import 'package:feedu/features/post_grade_second_screen/domain/entities/post_grade_second_screen_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'post_grade_second_screen_model.freezed.dart';
part 'post_grade_second_screen_model.g.dart';

@freezed
abstract class PostGradeSecondScreenModel with _$PostGradeSecondScreenModel {
  const factory PostGradeSecondScreenModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _PostGradeSecondScreenModel;

  factory PostGradeSecondScreenModel.fromJson(Map<String, Object?> json) => _$PostGradeSecondScreenModelFromJson(json);
}



extension PostGradeSecondScreenModelMapper on PostGradeSecondScreenModel {
  PostGradeSecondScreenEntity toEntity() {
    return PostGradeSecondScreenEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
