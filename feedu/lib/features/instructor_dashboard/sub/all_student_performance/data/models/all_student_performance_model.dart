import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/domain/entities/all_student_performance_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'all_student_performance_model.freezed.dart';
part 'all_student_performance_model.g.dart';

@freezed
abstract class AllStudentPerformanceModel with _$AllStudentPerformanceModel {
  const factory AllStudentPerformanceModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _AllStudentPerformanceModel;

  factory AllStudentPerformanceModel.fromJson(Map<String, Object?> json) => _$AllStudentPerformanceModelFromJson(json);
}



extension AllStudentPerformanceModelMapper on AllStudentPerformanceModel {
  AllStudentPerformanceEntity toEntity() {
    return AllStudentPerformanceEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
