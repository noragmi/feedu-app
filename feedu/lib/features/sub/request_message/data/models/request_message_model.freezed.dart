// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'request_message_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RequestMessageModel {

@JsonKey(name: 'student_id') String get studentId;@JsonKey(name: 'bootcamp_id') String get bootcampId;@JsonKey(name: 'students') StudentInfoModel get student;@JsonKey(name: 'bootcamps') BootcampInfoModel get bootcamp;
/// Create a copy of RequestMessageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestMessageModelCopyWith<RequestMessageModel> get copyWith => _$RequestMessageModelCopyWithImpl<RequestMessageModel>(this as RequestMessageModel, _$identity);

  /// Serializes this RequestMessageModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestMessageModel&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.bootcampId, bootcampId) || other.bootcampId == bootcampId)&&(identical(other.student, student) || other.student == student)&&(identical(other.bootcamp, bootcamp) || other.bootcamp == bootcamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,studentId,bootcampId,student,bootcamp);

@override
String toString() {
  return 'RequestMessageModel(studentId: $studentId, bootcampId: $bootcampId, student: $student, bootcamp: $bootcamp)';
}


}

/// @nodoc
abstract mixin class $RequestMessageModelCopyWith<$Res>  {
  factory $RequestMessageModelCopyWith(RequestMessageModel value, $Res Function(RequestMessageModel) _then) = _$RequestMessageModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'student_id') String studentId,@JsonKey(name: 'bootcamp_id') String bootcampId,@JsonKey(name: 'students') StudentInfoModel student,@JsonKey(name: 'bootcamps') BootcampInfoModel bootcamp
});


$StudentInfoModelCopyWith<$Res> get student;$BootcampInfoModelCopyWith<$Res> get bootcamp;

}
/// @nodoc
class _$RequestMessageModelCopyWithImpl<$Res>
    implements $RequestMessageModelCopyWith<$Res> {
  _$RequestMessageModelCopyWithImpl(this._self, this._then);

  final RequestMessageModel _self;
  final $Res Function(RequestMessageModel) _then;

/// Create a copy of RequestMessageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? studentId = null,Object? bootcampId = null,Object? student = null,Object? bootcamp = null,}) {
  return _then(_self.copyWith(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,bootcampId: null == bootcampId ? _self.bootcampId : bootcampId // ignore: cast_nullable_to_non_nullable
as String,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as StudentInfoModel,bootcamp: null == bootcamp ? _self.bootcamp : bootcamp // ignore: cast_nullable_to_non_nullable
as BootcampInfoModel,
  ));
}
/// Create a copy of RequestMessageModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentInfoModelCopyWith<$Res> get student {
  
  return $StudentInfoModelCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}/// Create a copy of RequestMessageModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BootcampInfoModelCopyWith<$Res> get bootcamp {
  
  return $BootcampInfoModelCopyWith<$Res>(_self.bootcamp, (value) {
    return _then(_self.copyWith(bootcamp: value));
  });
}
}


/// Adds pattern-matching-related methods to [RequestMessageModel].
extension RequestMessageModelPatterns on RequestMessageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RequestMessageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequestMessageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RequestMessageModel value)  $default,){
final _that = this;
switch (_that) {
case _RequestMessageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RequestMessageModel value)?  $default,){
final _that = this;
switch (_that) {
case _RequestMessageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'student_id')  String studentId, @JsonKey(name: 'bootcamp_id')  String bootcampId, @JsonKey(name: 'students')  StudentInfoModel student, @JsonKey(name: 'bootcamps')  BootcampInfoModel bootcamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RequestMessageModel() when $default != null:
return $default(_that.studentId,_that.bootcampId,_that.student,_that.bootcamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'student_id')  String studentId, @JsonKey(name: 'bootcamp_id')  String bootcampId, @JsonKey(name: 'students')  StudentInfoModel student, @JsonKey(name: 'bootcamps')  BootcampInfoModel bootcamp)  $default,) {final _that = this;
switch (_that) {
case _RequestMessageModel():
return $default(_that.studentId,_that.bootcampId,_that.student,_that.bootcamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'student_id')  String studentId, @JsonKey(name: 'bootcamp_id')  String bootcampId, @JsonKey(name: 'students')  StudentInfoModel student, @JsonKey(name: 'bootcamps')  BootcampInfoModel bootcamp)?  $default,) {final _that = this;
switch (_that) {
case _RequestMessageModel() when $default != null:
return $default(_that.studentId,_that.bootcampId,_that.student,_that.bootcamp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RequestMessageModel implements RequestMessageModel {
  const _RequestMessageModel({@JsonKey(name: 'student_id') required this.studentId, @JsonKey(name: 'bootcamp_id') required this.bootcampId, @JsonKey(name: 'students') required this.student, @JsonKey(name: 'bootcamps') required this.bootcamp});
  factory _RequestMessageModel.fromJson(Map<String, dynamic> json) => _$RequestMessageModelFromJson(json);

@override@JsonKey(name: 'student_id') final  String studentId;
@override@JsonKey(name: 'bootcamp_id') final  String bootcampId;
@override@JsonKey(name: 'students') final  StudentInfoModel student;
@override@JsonKey(name: 'bootcamps') final  BootcampInfoModel bootcamp;

/// Create a copy of RequestMessageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestMessageModelCopyWith<_RequestMessageModel> get copyWith => __$RequestMessageModelCopyWithImpl<_RequestMessageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RequestMessageModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestMessageModel&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.bootcampId, bootcampId) || other.bootcampId == bootcampId)&&(identical(other.student, student) || other.student == student)&&(identical(other.bootcamp, bootcamp) || other.bootcamp == bootcamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,studentId,bootcampId,student,bootcamp);

@override
String toString() {
  return 'RequestMessageModel(studentId: $studentId, bootcampId: $bootcampId, student: $student, bootcamp: $bootcamp)';
}


}

/// @nodoc
abstract mixin class _$RequestMessageModelCopyWith<$Res> implements $RequestMessageModelCopyWith<$Res> {
  factory _$RequestMessageModelCopyWith(_RequestMessageModel value, $Res Function(_RequestMessageModel) _then) = __$RequestMessageModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'student_id') String studentId,@JsonKey(name: 'bootcamp_id') String bootcampId,@JsonKey(name: 'students') StudentInfoModel student,@JsonKey(name: 'bootcamps') BootcampInfoModel bootcamp
});


@override $StudentInfoModelCopyWith<$Res> get student;@override $BootcampInfoModelCopyWith<$Res> get bootcamp;

}
/// @nodoc
class __$RequestMessageModelCopyWithImpl<$Res>
    implements _$RequestMessageModelCopyWith<$Res> {
  __$RequestMessageModelCopyWithImpl(this._self, this._then);

  final _RequestMessageModel _self;
  final $Res Function(_RequestMessageModel) _then;

/// Create a copy of RequestMessageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? studentId = null,Object? bootcampId = null,Object? student = null,Object? bootcamp = null,}) {
  return _then(_RequestMessageModel(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,bootcampId: null == bootcampId ? _self.bootcampId : bootcampId // ignore: cast_nullable_to_non_nullable
as String,student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as StudentInfoModel,bootcamp: null == bootcamp ? _self.bootcamp : bootcamp // ignore: cast_nullable_to_non_nullable
as BootcampInfoModel,
  ));
}

/// Create a copy of RequestMessageModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StudentInfoModelCopyWith<$Res> get student {
  
  return $StudentInfoModelCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}/// Create a copy of RequestMessageModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BootcampInfoModelCopyWith<$Res> get bootcamp {
  
  return $BootcampInfoModelCopyWith<$Res>(_self.bootcamp, (value) {
    return _then(_self.copyWith(bootcamp: value));
  });
}
}

// dart format on
