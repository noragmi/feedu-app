import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/entities/top_less_student_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'top_less_student_model.freezed.dart';
part 'top_less_student_model.g.dart';

@freezed
abstract class TopLessStudentModel with _$TopLessStudentModel {
  const factory TopLessStudentModel({
 required int id,
    required String firstName,
    required String lastName,
    required int grade,
    required String status,
  }) = _TopLessStudentModel;

  factory TopLessStudentModel.fromJson(Map<String, Object?> json) => _$TopLessStudentModelFromJson(json);
}



extension TopLessStudentModelMapper on TopLessStudentModel {
  TopLessStudentEntity toEntity() {
    return TopLessStudentEntity(id: id, firstName: firstName, lastName: lastName,grade:grade ,status:status);
  }
  }
