import 'package:feedu/features/post_grade_first_screen/domain/entities/post_grade_first_screen_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'post_grade_first_screen_model.freezed.dart';
part 'post_grade_first_screen_model.g.dart';

@freezed
abstract class PostGradeFirstScreenModel with _$PostGradeFirstScreenModel {
  const factory PostGradeFirstScreenModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _PostGradeFirstScreenModel;

  factory PostGradeFirstScreenModel.fromJson(Map<String, Object?> json) => _$PostGradeFirstScreenModelFromJson(json);
}



extension PostGradeFirstScreenModelMapper on PostGradeFirstScreenModel {
  PostGradeFirstScreenEntity toEntity() {
    return PostGradeFirstScreenEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
