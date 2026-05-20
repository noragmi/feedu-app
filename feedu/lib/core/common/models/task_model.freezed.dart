// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TaskModel {

 String? get id;@JsonKey(name: 'task_title') String get title;@JsonKey(name: 'task_category') TaskCategory get category;@JsonKey(name: 'github_link') String get githubUrl; DateTime get deadline; String? get description;@JsonKey(name: 'instructor_id') String? get createdBy;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'submission_status') SubmissionStatus? get submissionStatus;@JsonKey(name: 'submission_repo_url') String? get submissionRepoUrl;
/// Create a copy of TaskModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskModelCopyWith<TaskModel> get copyWith => _$TaskModelCopyWithImpl<TaskModel>(this as TaskModel, _$identity);

  /// Serializes this TaskModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.category, category) || other.category == category)&&(identical(other.githubUrl, githubUrl) || other.githubUrl == githubUrl)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.submissionStatus, submissionStatus) || other.submissionStatus == submissionStatus)&&(identical(other.submissionRepoUrl, submissionRepoUrl) || other.submissionRepoUrl == submissionRepoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,category,githubUrl,deadline,description,createdBy,createdAt,submissionStatus,submissionRepoUrl);

@override
String toString() {
  return 'TaskModel(id: $id, title: $title, category: $category, githubUrl: $githubUrl, deadline: $deadline, description: $description, createdBy: $createdBy, createdAt: $createdAt, submissionStatus: $submissionStatus, submissionRepoUrl: $submissionRepoUrl)';
}


}

/// @nodoc
abstract mixin class $TaskModelCopyWith<$Res>  {
  factory $TaskModelCopyWith(TaskModel value, $Res Function(TaskModel) _then) = _$TaskModelCopyWithImpl;
@useResult
$Res call({
 String? id,@JsonKey(name: 'task_title') String title,@JsonKey(name: 'task_category') TaskCategory category,@JsonKey(name: 'github_link') String githubUrl, DateTime deadline, String? description,@JsonKey(name: 'instructor_id') String? createdBy,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'submission_status') SubmissionStatus? submissionStatus,@JsonKey(name: 'submission_repo_url') String? submissionRepoUrl
});




}
/// @nodoc
class _$TaskModelCopyWithImpl<$Res>
    implements $TaskModelCopyWith<$Res> {
  _$TaskModelCopyWithImpl(this._self, this._then);

  final TaskModel _self;
  final $Res Function(TaskModel) _then;

/// Create a copy of TaskModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = null,Object? category = null,Object? githubUrl = null,Object? deadline = null,Object? description = freezed,Object? createdBy = freezed,Object? createdAt = freezed,Object? submissionStatus = freezed,Object? submissionRepoUrl = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as TaskCategory,githubUrl: null == githubUrl ? _self.githubUrl : githubUrl // ignore: cast_nullable_to_non_nullable
as String,deadline: null == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,submissionStatus: freezed == submissionStatus ? _self.submissionStatus : submissionStatus // ignore: cast_nullable_to_non_nullable
as SubmissionStatus?,submissionRepoUrl: freezed == submissionRepoUrl ? _self.submissionRepoUrl : submissionRepoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TaskModel].
extension TaskModelPatterns on TaskModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TaskModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TaskModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TaskModel value)  $default,){
final _that = this;
switch (_that) {
case _TaskModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TaskModel value)?  $default,){
final _that = this;
switch (_that) {
case _TaskModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? id, @JsonKey(name: 'task_title')  String title, @JsonKey(name: 'task_category')  TaskCategory category, @JsonKey(name: 'github_link')  String githubUrl,  DateTime deadline,  String? description, @JsonKey(name: 'instructor_id')  String? createdBy, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'submission_status')  SubmissionStatus? submissionStatus, @JsonKey(name: 'submission_repo_url')  String? submissionRepoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TaskModel() when $default != null:
return $default(_that.id,_that.title,_that.category,_that.githubUrl,_that.deadline,_that.description,_that.createdBy,_that.createdAt,_that.submissionStatus,_that.submissionRepoUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? id, @JsonKey(name: 'task_title')  String title, @JsonKey(name: 'task_category')  TaskCategory category, @JsonKey(name: 'github_link')  String githubUrl,  DateTime deadline,  String? description, @JsonKey(name: 'instructor_id')  String? createdBy, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'submission_status')  SubmissionStatus? submissionStatus, @JsonKey(name: 'submission_repo_url')  String? submissionRepoUrl)  $default,) {final _that = this;
switch (_that) {
case _TaskModel():
return $default(_that.id,_that.title,_that.category,_that.githubUrl,_that.deadline,_that.description,_that.createdBy,_that.createdAt,_that.submissionStatus,_that.submissionRepoUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? id, @JsonKey(name: 'task_title')  String title, @JsonKey(name: 'task_category')  TaskCategory category, @JsonKey(name: 'github_link')  String githubUrl,  DateTime deadline,  String? description, @JsonKey(name: 'instructor_id')  String? createdBy, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'submission_status')  SubmissionStatus? submissionStatus, @JsonKey(name: 'submission_repo_url')  String? submissionRepoUrl)?  $default,) {final _that = this;
switch (_that) {
case _TaskModel() when $default != null:
return $default(_that.id,_that.title,_that.category,_that.githubUrl,_that.deadline,_that.description,_that.createdBy,_that.createdAt,_that.submissionStatus,_that.submissionRepoUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TaskModel implements TaskModel {
  const _TaskModel({this.id, @JsonKey(name: 'task_title') required this.title, @JsonKey(name: 'task_category') required this.category, @JsonKey(name: 'github_link') required this.githubUrl, required this.deadline, this.description, @JsonKey(name: 'instructor_id') this.createdBy, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'submission_status') this.submissionStatus, @JsonKey(name: 'submission_repo_url') this.submissionRepoUrl});
  factory _TaskModel.fromJson(Map<String, dynamic> json) => _$TaskModelFromJson(json);

@override final  String? id;
@override@JsonKey(name: 'task_title') final  String title;
@override@JsonKey(name: 'task_category') final  TaskCategory category;
@override@JsonKey(name: 'github_link') final  String githubUrl;
@override final  DateTime deadline;
@override final  String? description;
@override@JsonKey(name: 'instructor_id') final  String? createdBy;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'submission_status') final  SubmissionStatus? submissionStatus;
@override@JsonKey(name: 'submission_repo_url') final  String? submissionRepoUrl;

/// Create a copy of TaskModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TaskModelCopyWith<_TaskModel> get copyWith => __$TaskModelCopyWithImpl<_TaskModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TaskModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TaskModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.category, category) || other.category == category)&&(identical(other.githubUrl, githubUrl) || other.githubUrl == githubUrl)&&(identical(other.deadline, deadline) || other.deadline == deadline)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.submissionStatus, submissionStatus) || other.submissionStatus == submissionStatus)&&(identical(other.submissionRepoUrl, submissionRepoUrl) || other.submissionRepoUrl == submissionRepoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,category,githubUrl,deadline,description,createdBy,createdAt,submissionStatus,submissionRepoUrl);

@override
String toString() {
  return 'TaskModel(id: $id, title: $title, category: $category, githubUrl: $githubUrl, deadline: $deadline, description: $description, createdBy: $createdBy, createdAt: $createdAt, submissionStatus: $submissionStatus, submissionRepoUrl: $submissionRepoUrl)';
}


}

/// @nodoc
abstract mixin class _$TaskModelCopyWith<$Res> implements $TaskModelCopyWith<$Res> {
  factory _$TaskModelCopyWith(_TaskModel value, $Res Function(_TaskModel) _then) = __$TaskModelCopyWithImpl;
@override @useResult
$Res call({
 String? id,@JsonKey(name: 'task_title') String title,@JsonKey(name: 'task_category') TaskCategory category,@JsonKey(name: 'github_link') String githubUrl, DateTime deadline, String? description,@JsonKey(name: 'instructor_id') String? createdBy,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'submission_status') SubmissionStatus? submissionStatus,@JsonKey(name: 'submission_repo_url') String? submissionRepoUrl
});




}
/// @nodoc
class __$TaskModelCopyWithImpl<$Res>
    implements _$TaskModelCopyWith<$Res> {
  __$TaskModelCopyWithImpl(this._self, this._then);

  final _TaskModel _self;
  final $Res Function(_TaskModel) _then;

/// Create a copy of TaskModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = null,Object? category = null,Object? githubUrl = null,Object? deadline = null,Object? description = freezed,Object? createdBy = freezed,Object? createdAt = freezed,Object? submissionStatus = freezed,Object? submissionRepoUrl = freezed,}) {
  return _then(_TaskModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as TaskCategory,githubUrl: null == githubUrl ? _self.githubUrl : githubUrl // ignore: cast_nullable_to_non_nullable
as String,deadline: null == deadline ? _self.deadline : deadline // ignore: cast_nullable_to_non_nullable
as DateTime,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,submissionStatus: freezed == submissionStatus ? _self.submissionStatus : submissionStatus // ignore: cast_nullable_to_non_nullable
as SubmissionStatus?,submissionRepoUrl: freezed == submissionRepoUrl ? _self.submissionRepoUrl : submissionRepoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
