// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_dashboard_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentDashboardInstructorModel {

@JsonKey(name: 'student_id') String get studentId;@JsonKey(name: 'first_name') String get firstName;@JsonKey(name: 'last_name') String get lastName; String get email;@JsonKey(name: 'bootcamp_id') String? get bootcampId;@JsonKey(name: 'bootcamp_name') String? get bootcampName;@JsonKey(name: 'task_id') String? get taskId;@JsonKey(name: 'task_title') String? get taskTitle;@JsonKey(name: 'task_category') String? get taskCategory; DateTime? get deadline;@JsonKey(name: 'submission_status') String? get submissionStatus;@JsonKey(name: 'submission_repo_url') String? get submissionRepoUrl;@JsonKey(name: 'submitted_at') DateTime? get submittedAt;@JsonKey(name: 'accepted_at') DateTime? get acceptedAt;@JsonKey(name: 'grade_task') num? get gradeTask;@JsonKey(name: 'status_grade') String? get statusGrade; String? get feedback;@JsonKey(name: 'grade_updated_at') DateTime? get gradeUpdatedAt;
/// Create a copy of StudentDashboardInstructorModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentDashboardInstructorModelCopyWith<StudentDashboardInstructorModel> get copyWith => _$StudentDashboardInstructorModelCopyWithImpl<StudentDashboardInstructorModel>(this as StudentDashboardInstructorModel, _$identity);

  /// Serializes this StudentDashboardInstructorModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentDashboardInstructorModel&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.bootcampId, bootcampId) || other.bootcampId == bootcampId)&&(identical(other.bootcampName, bootcampName) || other.bootcampName == bootcampName)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.taskTitle, taskTitle) || other.taskTitle == taskTitle)&&(identical(other.taskCategory, taskCategory) || other.taskCategory == taskCategory)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.submissionStatus, submissionStatus) || other.submissionStatus == submissionStatus)&&(identical(other.submissionRepoUrl, submissionRepoUrl) || other.submissionRepoUrl == submissionRepoUrl)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.acceptedAt, acceptedAt) || other.acceptedAt == acceptedAt)&&(identical(other.gradeTask, gradeTask) || other.gradeTask == gradeTask)&&(identical(other.statusGrade, statusGrade) || other.statusGrade == statusGrade)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.gradeUpdatedAt, gradeUpdatedAt) || other.gradeUpdatedAt == gradeUpdatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,studentId,firstName,lastName,email,bootcampId,bootcampName,taskId,taskTitle,taskCategory,deadline,submissionStatus,submissionRepoUrl,submittedAt,acceptedAt,gradeTask,statusGrade,feedback,gradeUpdatedAt);

@override
String toString() {
  return 'StudentDashboardInstructorModel(studentId: $studentId, firstName: $firstName, lastName: $lastName, email: $email, bootcampId: $bootcampId, bootcampName: $bootcampName, taskId: $taskId, taskTitle: $taskTitle, taskCategory: $taskCategory, deadline: $deadline, submissionStatus: $submissionStatus, submissionRepoUrl: $submissionRepoUrl, submittedAt: $submittedAt, acceptedAt: $acceptedAt, gradeTask: $gradeTask, statusGrade: $statusGrade, feedback: $feedback, gradeUpdatedAt: $gradeUpdatedAt)';
}


}

/// @nodoc
abstract mixin class $StudentDashboardInstructorModelCopyWith<$Res>  {
  factory $StudentDashboardInstructorModelCopyWith(StudentDashboardInstructorModel value, $Res Function(StudentDashboardInstructorModel) _then) = _$StudentDashboardInstructorModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'student_id') String studentId,@JsonKey(name: 'first_name') String firstName,@JsonKey(name: 'last_name') String lastName, String email,@JsonKey(name: 'bootcamp_id') String? bootcampId,@JsonKey(name: 'bootcamp_name') String? bootcampName,@JsonKey(name: 'task_id') String? taskId,@JsonKey(name: 'task_title') String? taskTitle,@JsonKey(name: 'task_category') String? taskCategory, DateTime? deadline,@JsonKey(name: 'submission_status') String? submissionStatus,@JsonKey(name: 'submission_repo_url') String? submissionRepoUrl,@JsonKey(name: 'submitted_at') DateTime? submittedAt,@JsonKey(name: 'accepted_at') DateTime? acceptedAt,@JsonKey(name: 'grade_task') num? gradeTask,@JsonKey(name: 'status_grade') String? statusGrade, String? feedback,@JsonKey(name: 'grade_updated_at') DateTime? gradeUpdatedAt
});




}
/// @nodoc
class _$StudentDashboardInstructorModelCopyWithImpl<$Res>
    implements $StudentDashboardInstructorModelCopyWith<$Res> {
  _$StudentDashboardInstructorModelCopyWithImpl(this._self, this._then);

  final StudentDashboardInstructorModel _self;
  final $Res Function(StudentDashboardInstructorModel) _then;

/// Create a copy of StudentDashboardInstructorModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? studentId = null,Object? firstName = null,Object? lastName = null,Object? email = null,Object? bootcampId = freezed,Object? bootcampName = freezed,Object? taskId = freezed,Object? taskTitle = freezed,Object? taskCategory = freezed,Object? deadline = freezed,Object? submissionStatus = freezed,Object? submissionRepoUrl = freezed,Object? submittedAt = freezed,Object? acceptedAt = freezed,Object? gradeTask = freezed,Object? statusGrade = freezed,Object? feedback = freezed,Object? gradeUpdatedAt = freezed,}) {
  return _then(_self.copyWith(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,bootcampId: freezed == bootcampId ? _self.bootcampId : bootcampId // ignore: cast_nullable_to_non_nullable
as String?,bootcampName: freezed == bootcampName ? _self.bootcampName : bootcampName // ignore: cast_nullable_to_non_nullable
as String?,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,taskTitle: freezed == taskTitle ? _self.taskTitle : taskTitle // ignore: cast_nullable_to_non_nullable
as String?,taskCategory: freezed == taskCategory ? _self.taskCategory : taskCategory // ignore: cast_nullable_to_non_nullable
as String?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,submissionStatus: freezed == submissionStatus ? _self.submissionStatus : submissionStatus // ignore: cast_nullable_to_non_nullable
as String?,submissionRepoUrl: freezed == submissionRepoUrl ? _self.submissionRepoUrl : submissionRepoUrl // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,acceptedAt: freezed == acceptedAt ? _self.acceptedAt : acceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,gradeTask: freezed == gradeTask ? _self.gradeTask : gradeTask // ignore: cast_nullable_to_non_nullable
as num?,statusGrade: freezed == statusGrade ? _self.statusGrade : statusGrade // ignore: cast_nullable_to_non_nullable
as String?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,gradeUpdatedAt: freezed == gradeUpdatedAt ? _self.gradeUpdatedAt : gradeUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentDashboardInstructorModel].
extension StudentDashboardInstructorModelPatterns on StudentDashboardInstructorModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentDashboardInstructorModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentDashboardInstructorModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentDashboardInstructorModel value)  $default,){
final _that = this;
switch (_that) {
case _StudentDashboardInstructorModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentDashboardInstructorModel value)?  $default,){
final _that = this;
switch (_that) {
case _StudentDashboardInstructorModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'student_id')  String studentId, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String lastName,  String email, @JsonKey(name: 'bootcamp_id')  String? bootcampId, @JsonKey(name: 'bootcamp_name')  String? bootcampName, @JsonKey(name: 'task_id')  String? taskId, @JsonKey(name: 'task_title')  String? taskTitle, @JsonKey(name: 'task_category')  String? taskCategory,  DateTime? deadline, @JsonKey(name: 'submission_status')  String? submissionStatus, @JsonKey(name: 'submission_repo_url')  String? submissionRepoUrl, @JsonKey(name: 'submitted_at')  DateTime? submittedAt, @JsonKey(name: 'accepted_at')  DateTime? acceptedAt, @JsonKey(name: 'grade_task')  num? gradeTask, @JsonKey(name: 'status_grade')  String? statusGrade,  String? feedback, @JsonKey(name: 'grade_updated_at')  DateTime? gradeUpdatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentDashboardInstructorModel() when $default != null:
return $default(_that.studentId,_that.firstName,_that.lastName,_that.email,_that.bootcampId,_that.bootcampName,_that.taskId,_that.taskTitle,_that.taskCategory,_that.deadline,_that.submissionStatus,_that.submissionRepoUrl,_that.submittedAt,_that.acceptedAt,_that.gradeTask,_that.statusGrade,_that.feedback,_that.gradeUpdatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'student_id')  String studentId, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String lastName,  String email, @JsonKey(name: 'bootcamp_id')  String? bootcampId, @JsonKey(name: 'bootcamp_name')  String? bootcampName, @JsonKey(name: 'task_id')  String? taskId, @JsonKey(name: 'task_title')  String? taskTitle, @JsonKey(name: 'task_category')  String? taskCategory,  DateTime? deadline, @JsonKey(name: 'submission_status')  String? submissionStatus, @JsonKey(name: 'submission_repo_url')  String? submissionRepoUrl, @JsonKey(name: 'submitted_at')  DateTime? submittedAt, @JsonKey(name: 'accepted_at')  DateTime? acceptedAt, @JsonKey(name: 'grade_task')  num? gradeTask, @JsonKey(name: 'status_grade')  String? statusGrade,  String? feedback, @JsonKey(name: 'grade_updated_at')  DateTime? gradeUpdatedAt)  $default,) {final _that = this;
switch (_that) {
case _StudentDashboardInstructorModel():
return $default(_that.studentId,_that.firstName,_that.lastName,_that.email,_that.bootcampId,_that.bootcampName,_that.taskId,_that.taskTitle,_that.taskCategory,_that.deadline,_that.submissionStatus,_that.submissionRepoUrl,_that.submittedAt,_that.acceptedAt,_that.gradeTask,_that.statusGrade,_that.feedback,_that.gradeUpdatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'student_id')  String studentId, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String lastName,  String email, @JsonKey(name: 'bootcamp_id')  String? bootcampId, @JsonKey(name: 'bootcamp_name')  String? bootcampName, @JsonKey(name: 'task_id')  String? taskId, @JsonKey(name: 'task_title')  String? taskTitle, @JsonKey(name: 'task_category')  String? taskCategory,  DateTime? deadline, @JsonKey(name: 'submission_status')  String? submissionStatus, @JsonKey(name: 'submission_repo_url')  String? submissionRepoUrl, @JsonKey(name: 'submitted_at')  DateTime? submittedAt, @JsonKey(name: 'accepted_at')  DateTime? acceptedAt, @JsonKey(name: 'grade_task')  num? gradeTask, @JsonKey(name: 'status_grade')  String? statusGrade,  String? feedback, @JsonKey(name: 'grade_updated_at')  DateTime? gradeUpdatedAt)?  $default,) {final _that = this;
switch (_that) {
case _StudentDashboardInstructorModel() when $default != null:
return $default(_that.studentId,_that.firstName,_that.lastName,_that.email,_that.bootcampId,_that.bootcampName,_that.taskId,_that.taskTitle,_that.taskCategory,_that.deadline,_that.submissionStatus,_that.submissionRepoUrl,_that.submittedAt,_that.acceptedAt,_that.gradeTask,_that.statusGrade,_that.feedback,_that.gradeUpdatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentDashboardInstructorModel implements StudentDashboardInstructorModel {
  const _StudentDashboardInstructorModel({@JsonKey(name: 'student_id') required this.studentId, @JsonKey(name: 'first_name') required this.firstName, @JsonKey(name: 'last_name') required this.lastName, required this.email, @JsonKey(name: 'bootcamp_id') this.bootcampId, @JsonKey(name: 'bootcamp_name') this.bootcampName, @JsonKey(name: 'task_id') this.taskId, @JsonKey(name: 'task_title') this.taskTitle, @JsonKey(name: 'task_category') this.taskCategory, this.deadline, @JsonKey(name: 'submission_status') this.submissionStatus, @JsonKey(name: 'submission_repo_url') this.submissionRepoUrl, @JsonKey(name: 'submitted_at') this.submittedAt, @JsonKey(name: 'accepted_at') this.acceptedAt, @JsonKey(name: 'grade_task') this.gradeTask, @JsonKey(name: 'status_grade') this.statusGrade, this.feedback, @JsonKey(name: 'grade_updated_at') this.gradeUpdatedAt});
  factory _StudentDashboardInstructorModel.fromJson(Map<String, dynamic> json) => _$StudentDashboardInstructorModelFromJson(json);

@override@JsonKey(name: 'student_id') final  String studentId;
@override@JsonKey(name: 'first_name') final  String firstName;
@override@JsonKey(name: 'last_name') final  String lastName;
@override final  String email;
@override@JsonKey(name: 'bootcamp_id') final  String? bootcampId;
@override@JsonKey(name: 'bootcamp_name') final  String? bootcampName;
@override@JsonKey(name: 'task_id') final  String? taskId;
@override@JsonKey(name: 'task_title') final  String? taskTitle;
@override@JsonKey(name: 'task_category') final  String? taskCategory;
@override final  DateTime? deadline;
@override@JsonKey(name: 'submission_status') final  String? submissionStatus;
@override@JsonKey(name: 'submission_repo_url') final  String? submissionRepoUrl;
@override@JsonKey(name: 'submitted_at') final  DateTime? submittedAt;
@override@JsonKey(name: 'accepted_at') final  DateTime? acceptedAt;
@override@JsonKey(name: 'grade_task') final  num? gradeTask;
@override@JsonKey(name: 'status_grade') final  String? statusGrade;
@override final  String? feedback;
@override@JsonKey(name: 'grade_updated_at') final  DateTime? gradeUpdatedAt;

/// Create a copy of StudentDashboardInstructorModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentDashboardInstructorModelCopyWith<_StudentDashboardInstructorModel> get copyWith => __$StudentDashboardInstructorModelCopyWithImpl<_StudentDashboardInstructorModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentDashboardInstructorModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentDashboardInstructorModel&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.bootcampId, bootcampId) || other.bootcampId == bootcampId)&&(identical(other.bootcampName, bootcampName) || other.bootcampName == bootcampName)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.taskTitle, taskTitle) || other.taskTitle == taskTitle)&&(identical(other.taskCategory, taskCategory) || other.taskCategory == taskCategory)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.submissionStatus, submissionStatus) || other.submissionStatus == submissionStatus)&&(identical(other.submissionRepoUrl, submissionRepoUrl) || other.submissionRepoUrl == submissionRepoUrl)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.acceptedAt, acceptedAt) || other.acceptedAt == acceptedAt)&&(identical(other.gradeTask, gradeTask) || other.gradeTask == gradeTask)&&(identical(other.statusGrade, statusGrade) || other.statusGrade == statusGrade)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.gradeUpdatedAt, gradeUpdatedAt) || other.gradeUpdatedAt == gradeUpdatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,studentId,firstName,lastName,email,bootcampId,bootcampName,taskId,taskTitle,taskCategory,deadline,submissionStatus,submissionRepoUrl,submittedAt,acceptedAt,gradeTask,statusGrade,feedback,gradeUpdatedAt);

@override
String toString() {
  return 'StudentDashboardInstructorModel(studentId: $studentId, firstName: $firstName, lastName: $lastName, email: $email, bootcampId: $bootcampId, bootcampName: $bootcampName, taskId: $taskId, taskTitle: $taskTitle, taskCategory: $taskCategory, deadline: $deadline, submissionStatus: $submissionStatus, submissionRepoUrl: $submissionRepoUrl, submittedAt: $submittedAt, acceptedAt: $acceptedAt, gradeTask: $gradeTask, statusGrade: $statusGrade, feedback: $feedback, gradeUpdatedAt: $gradeUpdatedAt)';
}


}

/// @nodoc
abstract mixin class _$StudentDashboardInstructorModelCopyWith<$Res> implements $StudentDashboardInstructorModelCopyWith<$Res> {
  factory _$StudentDashboardInstructorModelCopyWith(_StudentDashboardInstructorModel value, $Res Function(_StudentDashboardInstructorModel) _then) = __$StudentDashboardInstructorModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'student_id') String studentId,@JsonKey(name: 'first_name') String firstName,@JsonKey(name: 'last_name') String lastName, String email,@JsonKey(name: 'bootcamp_id') String? bootcampId,@JsonKey(name: 'bootcamp_name') String? bootcampName,@JsonKey(name: 'task_id') String? taskId,@JsonKey(name: 'task_title') String? taskTitle,@JsonKey(name: 'task_category') String? taskCategory, DateTime? deadline,@JsonKey(name: 'submission_status') String? submissionStatus,@JsonKey(name: 'submission_repo_url') String? submissionRepoUrl,@JsonKey(name: 'submitted_at') DateTime? submittedAt,@JsonKey(name: 'accepted_at') DateTime? acceptedAt,@JsonKey(name: 'grade_task') num? gradeTask,@JsonKey(name: 'status_grade') String? statusGrade, String? feedback,@JsonKey(name: 'grade_updated_at') DateTime? gradeUpdatedAt
});




}
/// @nodoc
class __$StudentDashboardInstructorModelCopyWithImpl<$Res>
    implements _$StudentDashboardInstructorModelCopyWith<$Res> {
  __$StudentDashboardInstructorModelCopyWithImpl(this._self, this._then);

  final _StudentDashboardInstructorModel _self;
  final $Res Function(_StudentDashboardInstructorModel) _then;

/// Create a copy of StudentDashboardInstructorModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? studentId = null,Object? firstName = null,Object? lastName = null,Object? email = null,Object? bootcampId = freezed,Object? bootcampName = freezed,Object? taskId = freezed,Object? taskTitle = freezed,Object? taskCategory = freezed,Object? deadline = freezed,Object? submissionStatus = freezed,Object? submissionRepoUrl = freezed,Object? submittedAt = freezed,Object? acceptedAt = freezed,Object? gradeTask = freezed,Object? statusGrade = freezed,Object? feedback = freezed,Object? gradeUpdatedAt = freezed,}) {
  return _then(_StudentDashboardInstructorModel(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,bootcampId: freezed == bootcampId ? _self.bootcampId : bootcampId // ignore: cast_nullable_to_non_nullable
as String?,bootcampName: freezed == bootcampName ? _self.bootcampName : bootcampName // ignore: cast_nullable_to_non_nullable
as String?,taskId: freezed == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String?,taskTitle: freezed == taskTitle ? _self.taskTitle : taskTitle // ignore: cast_nullable_to_non_nullable
as String?,taskCategory: freezed == taskCategory ? _self.taskCategory : taskCategory // ignore: cast_nullable_to_non_nullable
as String?,deadline: freezed == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime?,submissionStatus: freezed == submissionStatus ? _self.submissionStatus : submissionStatus // ignore: cast_nullable_to_non_nullable
as String?,submissionRepoUrl: freezed == submissionRepoUrl ? _self.submissionRepoUrl : submissionRepoUrl // ignore: cast_nullable_to_non_nullable
as String?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,acceptedAt: freezed == acceptedAt ? _self.acceptedAt : acceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,gradeTask: freezed == gradeTask ? _self.gradeTask : gradeTask // ignore: cast_nullable_to_non_nullable
as num?,statusGrade: freezed == statusGrade ? _self.statusGrade : statusGrade // ignore: cast_nullable_to_non_nullable
as String?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,gradeUpdatedAt: freezed == gradeUpdatedAt ? _self.gradeUpdatedAt : gradeUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
