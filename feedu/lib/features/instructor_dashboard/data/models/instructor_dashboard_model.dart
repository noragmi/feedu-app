import 'package:feedu/features/instructor_dashboard/domain/entities/instructor_dashboard_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'instructor_dashboard_model.freezed.dart';
part 'instructor_dashboard_model.g.dart';

@freezed
abstract class InstructorDashboardModel with _$InstructorDashboardModel {
  const factory InstructorDashboardModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _InstructorDashboardModel;

  factory InstructorDashboardModel.fromJson(Map<String, Object?> json) => _$InstructorDashboardModelFromJson(json);
}



extension InstructorDashboardModelMapper on InstructorDashboardModel {
  InstructorDashboardEntity toEntity() {
    return InstructorDashboardEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
