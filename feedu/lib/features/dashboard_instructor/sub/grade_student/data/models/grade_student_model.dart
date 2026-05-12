import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/entities/grade_student_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'grade_student_model.freezed.dart';
part 'grade_student_model.g.dart';

@freezed
abstract class GradeStudentModel with _$GradeStudentModel {
  const factory GradeStudentModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _GradeStudentModel;

  factory GradeStudentModel.fromJson(Map<String, Object?> json) => _$GradeStudentModelFromJson(json);
}



extension GradeStudentModelMapper on GradeStudentModel {
  GradeStudentEntity toEntity() {
    return GradeStudentEntity(id: id ,status: '', grade: id, projectName: '', type: '');// temporary to test 
  }
  }
