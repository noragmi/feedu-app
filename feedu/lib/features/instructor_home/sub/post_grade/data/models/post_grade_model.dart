import 'package:feedu/features/instructor_home/sub/post_grade/domain/entities/post_grade_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'post_grade_model.freezed.dart';
part 'post_grade_model.g.dart';

@freezed
abstract class PostGradeModel with _$PostGradeModel {
  const factory PostGradeModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _PostGradeModel;

  factory PostGradeModel.fromJson(Map<String, Object?> json) => _$PostGradeModelFromJson(json);
}



extension PostGradeModelMapper on PostGradeModel {
  PostGradeEntity toEntity() {
    return PostGradeEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
