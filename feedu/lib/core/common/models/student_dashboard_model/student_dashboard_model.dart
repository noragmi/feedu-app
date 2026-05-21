import 'package:feedu/core/common/entities/student_dashboard_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'student_dashboard_model.freezed.dart';
part 'student_dashboard_model.g.dart';

@freezed
abstract class StudentDashboardInstructorModel with _$StudentDashboardInstructorModel {
  const factory StudentDashboardInstructorModel({
    @JsonKey(name: 'student_id') required String studentId,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    required String email,
  
    @JsonKey(name: 'bootcamp_id') String? bootcampId,
    @JsonKey(name: 'bootcamp_name') String? bootcampName,

    @JsonKey(name: 'task_id') String? taskId,
    @JsonKey(name: 'task_title') String? taskTitle,
    @JsonKey(name: 'task_category') String? taskCategory,
    DateTime? deadline,

    @JsonKey(name: 'submission_status') String? submissionStatus,
    @JsonKey(name: 'submission_repo_url') String? submissionRepoUrl,
    @JsonKey(name: 'submitted_at') DateTime? submittedAt,
    @JsonKey(name: 'accepted_at') DateTime? acceptedAt,

    @JsonKey(name: 'grade_task') num? gradeTask,
    @JsonKey(name: 'status_grade') String? statusGrade,
    String? feedback,
    @JsonKey(name: 'grade_updated_at') DateTime? gradeUpdatedAt,
    
  }) = _StudentDashboardInstructorModel;

  factory StudentDashboardInstructorModel.fromJson(Map<String, dynamic> json) =>
      _$StudentDashboardInstructorModelFromJson(json);
}

extension StudentDashboardInstructorModelMapper on StudentDashboardInstructorModel {
  StudentDashboardInstructorEntity toEntity() {
    return StudentDashboardInstructorEntity(
      studentId: studentId,
      firstName: firstName,
      lastName: lastName,
      email: email,
      bootcampId: bootcampId,
      bootcampName: bootcampName,
      taskId: taskId,
      taskTitle: taskTitle,
      taskCategory: taskCategory,
      deadline: deadline,
      submissionStatus: submissionStatus,
      submissionRepoUrl: submissionRepoUrl,
      submittedAt: submittedAt,
      acceptedAt: acceptedAt,
      gradeTask: gradeTask,
      statusGrade: statusGrade,
      feedback: feedback,
      gradeUpdatedAt: gradeUpdatedAt,
    );
  }
}
