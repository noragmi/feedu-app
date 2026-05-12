import 'package:feedu/features/dashboard_instructor/domain/entities/dashboard_instructor_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'dashboard_instructor_model.freezed.dart';
part 'dashboard_instructor_model.g.dart';

@freezed
abstract class DashboardInstructorModel with _$DashboardInstructorModel {
  const factory DashboardInstructorModel({
    required int id,
    required String firstName,
    required String lastName,
    
  }) = _DashboardInstructorModel;

  factory DashboardInstructorModel.fromJson(Map<String, Object?> json) => _$DashboardInstructorModelFromJson(json);
}



extension DashboardInstructorModelMapper on DashboardInstructorModel {
  DashboardInstructorEntity toEntity() {
    return DashboardInstructorEntity(id: id, firstName: firstName, lastName: lastName);
  }
  }
