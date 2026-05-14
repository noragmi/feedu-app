import 'package:feedu/features/student_dashboard/domain/entities/student_dashboard_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'student_dashboard_model.freezed.dart';
part 'student_dashboard_model.g.dart';

@freezed
abstract class StudentDashboardModel with _$StudentDashboardModel {
  const factory StudentDashboardModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _StudentDashboardModel;

  factory StudentDashboardModel.fromJson(Map<String, Object?> json) => _$StudentDashboardModelFromJson(json);
}



extension StudentDashboardModelMapper on StudentDashboardModel {
  StudentDashboardEntity toEntity() {
    return StudentDashboardEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
