// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submission_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmissionModel {

 String get id;@JsonKey(name: 'task_id') String get taskId;@JsonKey(name: 'student_id') String get studentId; String get status;@JsonKey(name: 'submission_repo_url') String? get submissionRepoUrl;@JsonKey(name: 'accepted_at') DateTime? get acceptedAt;@JsonKey(name: 'submitted_at') DateTime? get submittedAt;@JsonKey(name: 'task') Map<String, dynamic>? get task;@JsonKey(name: 'grade') Map<String, dynamic>? get grade;
/// Create a copy of SubmissionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmissionModelCopyWith<SubmissionModel> get copyWith => _$SubmissionModelCopyWithImpl<SubmissionModel>(this as SubmissionModel, _$identity);

  /// Serializes this SubmissionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmissionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.status, status) || other.status == status)&&(identical(other.submissionRepoUrl, submissionRepoUrl) || other.submissionRepoUrl == submissionRepoUrl)&&(identical(other.acceptedAt, acceptedAt) || other.acceptedAt == acceptedAt)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&const DeepCollectionEquality().equals(other.task, task)&&const DeepCollectionEquality().equals(other.grade, grade));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,taskId,studentId,status,submissionRepoUrl,acceptedAt,submittedAt,const DeepCollectionEquality().hash(task),const DeepCollectionEquality().hash(grade));

@override
String toString() {
  return 'SubmissionModel(id: $id, taskId: $taskId, studentId: $studentId, status: $status, submissionRepoUrl: $submissionRepoUrl, acceptedAt: $acceptedAt, submittedAt: $submittedAt, task: $task, grade: $grade)';
}


}

/// @nodoc
abstract mixin class $SubmissionModelCopyWith<$Res>  {
  factory $SubmissionModelCopyWith(SubmissionModel value, $Res Function(SubmissionModel) _then) = _$SubmissionModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'task_id') String taskId,@JsonKey(name: 'student_id') String studentId, String status,@JsonKey(name: 'submission_repo_url') String? submissionRepoUrl,@JsonKey(name: 'accepted_at') DateTime? acceptedAt,@JsonKey(name: 'submitted_at') DateTime? submittedAt,@JsonKey(name: 'task') Map<String, dynamic>? task,@JsonKey(name: 'grade') Map<String, dynamic>? grade
});




}
/// @nodoc
class _$SubmissionModelCopyWithImpl<$Res>
    implements $SubmissionModelCopyWith<$Res> {
  _$SubmissionModelCopyWithImpl(this._self, this._then);

  final SubmissionModel _self;
  final $Res Function(SubmissionModel) _then;

/// Create a copy of SubmissionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? taskId = null,Object? studentId = null,Object? status = null,Object? submissionRepoUrl = freezed,Object? acceptedAt = freezed,Object? submittedAt = freezed,Object? task = freezed,Object? grade = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,submissionRepoUrl: freezed == submissionRepoUrl ? _self.submissionRepoUrl : submissionRepoUrl // ignore: cast_nullable_to_non_nullable
as String?,acceptedAt: freezed == acceptedAt ? _self.acceptedAt : acceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,task: freezed == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,grade: freezed == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubmissionModel].
extension SubmissionModelPatterns on SubmissionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubmissionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubmissionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubmissionModel value)  $default,){
final _that = this;
switch (_that) {
case _SubmissionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubmissionModel value)?  $default,){
final _that = this;
switch (_that) {
case _SubmissionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'task_id')  String taskId, @JsonKey(name: 'student_id')  String studentId,  String status, @JsonKey(name: 'submission_repo_url')  String? submissionRepoUrl, @JsonKey(name: 'accepted_at')  DateTime? acceptedAt, @JsonKey(name: 'submitted_at')  DateTime? submittedAt, @JsonKey(name: 'task')  Map<String, dynamic>? task, @JsonKey(name: 'grade')  Map<String, dynamic>? grade)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubmissionModel() when $default != null:
return $default(_that.id,_that.taskId,_that.studentId,_that.status,_that.submissionRepoUrl,_that.acceptedAt,_that.submittedAt,_that.task,_that.grade);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'task_id')  String taskId, @JsonKey(name: 'student_id')  String studentId,  String status, @JsonKey(name: 'submission_repo_url')  String? submissionRepoUrl, @JsonKey(name: 'accepted_at')  DateTime? acceptedAt, @JsonKey(name: 'submitted_at')  DateTime? submittedAt, @JsonKey(name: 'task')  Map<String, dynamic>? task, @JsonKey(name: 'grade')  Map<String, dynamic>? grade)  $default,) {final _that = this;
switch (_that) {
case _SubmissionModel():
return $default(_that.id,_that.taskId,_that.studentId,_that.status,_that.submissionRepoUrl,_that.acceptedAt,_that.submittedAt,_that.task,_that.grade);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'task_id')  String taskId, @JsonKey(name: 'student_id')  String studentId,  String status, @JsonKey(name: 'submission_repo_url')  String? submissionRepoUrl, @JsonKey(name: 'accepted_at')  DateTime? acceptedAt, @JsonKey(name: 'submitted_at')  DateTime? submittedAt, @JsonKey(name: 'task')  Map<String, dynamic>? task, @JsonKey(name: 'grade')  Map<String, dynamic>? grade)?  $default,) {final _that = this;
switch (_that) {
case _SubmissionModel() when $default != null:
return $default(_that.id,_that.taskId,_that.studentId,_that.status,_that.submissionRepoUrl,_that.acceptedAt,_that.submittedAt,_that.task,_that.grade);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubmissionModel implements SubmissionModel {
  const _SubmissionModel({required this.id, @JsonKey(name: 'task_id') required this.taskId, @JsonKey(name: 'student_id') required this.studentId, required this.status, @JsonKey(name: 'submission_repo_url') this.submissionRepoUrl, @JsonKey(name: 'accepted_at') this.acceptedAt, @JsonKey(name: 'submitted_at') this.submittedAt, @JsonKey(name: 'task') final  Map<String, dynamic>? task, @JsonKey(name: 'grade') final  Map<String, dynamic>? grade}): _task = task,_grade = grade;
  factory _SubmissionModel.fromJson(Map<String, dynamic> json) => _$SubmissionModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'task_id') final  String taskId;
@override@JsonKey(name: 'student_id') final  String studentId;
@override final  String status;
@override@JsonKey(name: 'submission_repo_url') final  String? submissionRepoUrl;
@override@JsonKey(name: 'accepted_at') final  DateTime? acceptedAt;
@override@JsonKey(name: 'submitted_at') final  DateTime? submittedAt;
 final  Map<String, dynamic>? _task;
@override@JsonKey(name: 'task') Map<String, dynamic>? get task {
  final value = _task;
  if (value == null) return null;
  if (_task is EqualUnmodifiableMapView) return _task;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _grade;
@override@JsonKey(name: 'grade') Map<String, dynamic>? get grade {
  final value = _grade;
  if (value == null) return null;
  if (_grade is EqualUnmodifiableMapView) return _grade;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of SubmissionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmissionModelCopyWith<_SubmissionModel> get copyWith => __$SubmissionModelCopyWithImpl<_SubmissionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubmissionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmissionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.status, status) || other.status == status)&&(identical(other.submissionRepoUrl, submissionRepoUrl) || other.submissionRepoUrl == submissionRepoUrl)&&(identical(other.acceptedAt, acceptedAt) || other.acceptedAt == acceptedAt)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&const DeepCollectionEquality().equals(other._task, _task)&&const DeepCollectionEquality().equals(other._grade, _grade));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,taskId,studentId,status,submissionRepoUrl,acceptedAt,submittedAt,const DeepCollectionEquality().hash(_task),const DeepCollectionEquality().hash(_grade));

@override
String toString() {
  return 'SubmissionModel(id: $id, taskId: $taskId, studentId: $studentId, status: $status, submissionRepoUrl: $submissionRepoUrl, acceptedAt: $acceptedAt, submittedAt: $submittedAt, task: $task, grade: $grade)';
}


}

/// @nodoc
abstract mixin class _$SubmissionModelCopyWith<$Res> implements $SubmissionModelCopyWith<$Res> {
  factory _$SubmissionModelCopyWith(_SubmissionModel value, $Res Function(_SubmissionModel) _then) = __$SubmissionModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'task_id') String taskId,@JsonKey(name: 'student_id') String studentId, String status,@JsonKey(name: 'submission_repo_url') String? submissionRepoUrl,@JsonKey(name: 'accepted_at') DateTime? acceptedAt,@JsonKey(name: 'submitted_at') DateTime? submittedAt,@JsonKey(name: 'task') Map<String, dynamic>? task,@JsonKey(name: 'grade') Map<String, dynamic>? grade
});




}
/// @nodoc
class __$SubmissionModelCopyWithImpl<$Res>
    implements _$SubmissionModelCopyWith<$Res> {
  __$SubmissionModelCopyWithImpl(this._self, this._then);

  final _SubmissionModel _self;
  final $Res Function(_SubmissionModel) _then;

/// Create a copy of SubmissionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? taskId = null,Object? studentId = null,Object? status = null,Object? submissionRepoUrl = freezed,Object? acceptedAt = freezed,Object? submittedAt = freezed,Object? task = freezed,Object? grade = freezed,}) {
  return _then(_SubmissionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,submissionRepoUrl: freezed == submissionRepoUrl ? _self.submissionRepoUrl : submissionRepoUrl // ignore: cast_nullable_to_non_nullable
as String?,acceptedAt: freezed == acceptedAt ? _self.acceptedAt : acceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,task: freezed == task ? _self._task : task // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,grade: freezed == grade ? _self._grade : grade // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
