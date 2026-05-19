// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'top_less_student_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TopLessStudentModel {

 int get id; String get firstName; String get lastName; int get grade; String get status;
/// Create a copy of TopLessStudentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopLessStudentModelCopyWith<TopLessStudentModel> get copyWith => _$TopLessStudentModelCopyWithImpl<TopLessStudentModel>(this as TopLessStudentModel, _$identity);

  /// Serializes this TopLessStudentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopLessStudentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.grade, grade) || other.grade == grade)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,firstName,lastName,grade,status);

@override
String toString() {
  return 'TopLessStudentModel(id: $id, firstName: $firstName, lastName: $lastName, grade: $grade, status: $status)';
}


}

/// @nodoc
abstract mixin class $TopLessStudentModelCopyWith<$Res>  {
  factory $TopLessStudentModelCopyWith(TopLessStudentModel value, $Res Function(TopLessStudentModel) _then) = _$TopLessStudentModelCopyWithImpl;
@useResult
$Res call({
 int id, String firstName, String lastName, int grade, String status
});




}
/// @nodoc
class _$TopLessStudentModelCopyWithImpl<$Res>
    implements $TopLessStudentModelCopyWith<$Res> {
  _$TopLessStudentModelCopyWithImpl(this._self, this._then);

  final TopLessStudentModel _self;
  final $Res Function(TopLessStudentModel) _then;

/// Create a copy of TopLessStudentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? grade = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,grade: null == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TopLessStudentModel].
extension TopLessStudentModelPatterns on TopLessStudentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopLessStudentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopLessStudentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopLessStudentModel value)  $default,){
final _that = this;
switch (_that) {
case _TopLessStudentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopLessStudentModel value)?  $default,){
final _that = this;
switch (_that) {
case _TopLessStudentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String firstName,  String lastName,  int grade,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopLessStudentModel() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.grade,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String firstName,  String lastName,  int grade,  String status)  $default,) {final _that = this;
switch (_that) {
case _TopLessStudentModel():
return $default(_that.id,_that.firstName,_that.lastName,_that.grade,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String firstName,  String lastName,  int grade,  String status)?  $default,) {final _that = this;
switch (_that) {
case _TopLessStudentModel() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.grade,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TopLessStudentModel implements TopLessStudentModel {
  const _TopLessStudentModel({required this.id, required this.firstName, required this.lastName, required this.grade, required this.status});
  factory _TopLessStudentModel.fromJson(Map<String, dynamic> json) => _$TopLessStudentModelFromJson(json);

@override final  int id;
@override final  String firstName;
@override final  String lastName;
@override final  int grade;
@override final  String status;

/// Create a copy of TopLessStudentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopLessStudentModelCopyWith<_TopLessStudentModel> get copyWith => __$TopLessStudentModelCopyWithImpl<_TopLessStudentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TopLessStudentModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopLessStudentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.grade, grade) || other.grade == grade)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,firstName,lastName,grade,status);

@override
String toString() {
  return 'TopLessStudentModel(id: $id, firstName: $firstName, lastName: $lastName, grade: $grade, status: $status)';
}


}

/// @nodoc
abstract mixin class _$TopLessStudentModelCopyWith<$Res> implements $TopLessStudentModelCopyWith<$Res> {
  factory _$TopLessStudentModelCopyWith(_TopLessStudentModel value, $Res Function(_TopLessStudentModel) _then) = __$TopLessStudentModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String firstName, String lastName, int grade, String status
});




}
/// @nodoc
class __$TopLessStudentModelCopyWithImpl<$Res>
    implements _$TopLessStudentModelCopyWith<$Res> {
  __$TopLessStudentModelCopyWithImpl(this._self, this._then);

  final _TopLessStudentModel _self;
  final $Res Function(_TopLessStudentModel) _then;

/// Create a copy of TopLessStudentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? grade = null,Object? status = null,}) {
  return _then(_TopLessStudentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,grade: null == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
