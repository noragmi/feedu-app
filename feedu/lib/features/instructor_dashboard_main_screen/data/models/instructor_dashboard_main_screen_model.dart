import 'package:feedu/features/instructor_dashboard_main_screen/domain/entities/instructor_dashboard_main_screen_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'instructor_dashboard_main_screen_model.freezed.dart';
part 'instructor_dashboard_main_screen_model.g.dart';

@freezed
abstract class InstructorDashboardMainScreenModel with _$InstructorDashboardMainScreenModel {
  const factory InstructorDashboardMainScreenModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _InstructorDashboardMainScreenModel;

  factory InstructorDashboardMainScreenModel.fromJson(Map<String, Object?> json) => _$InstructorDashboardMainScreenModelFromJson(json);
}



extension InstructorDashboardMainScreenModelMapper on InstructorDashboardMainScreenModel {
  InstructorDashboardMainScreenEntity toEntity() {
    return InstructorDashboardMainScreenEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
