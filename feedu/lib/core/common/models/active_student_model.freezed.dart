// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_student_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActiveStudentModel {

 String get id;@JsonKey(name: 'first_name') String get firstName;@JsonKey(name: 'last_name') String get lastName; String? get email; String? get github;
/// Create a copy of ActiveStudentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveStudentModelCopyWith<ActiveStudentModel> get copyWith => _$ActiveStudentModelCopyWithImpl<ActiveStudentModel>(this as ActiveStudentModel, _$identity);

  /// Serializes this ActiveStudentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveStudentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.github, github) || other.github == github));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,firstName,lastName,email,github);

@override
String toString() {
  return 'ActiveStudentModel(id: $id, firstName: $firstName, lastName: $lastName, email: $email, github: $github)';
}


}

/// @nodoc
abstract mixin class $ActiveStudentModelCopyWith<$Res>  {
  factory $ActiveStudentModelCopyWith(ActiveStudentModel value, $Res Function(ActiveStudentModel) _then) = _$ActiveStudentModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'first_name') String firstName,@JsonKey(name: 'last_name') String lastName, String? email, String? github
});




}
/// @nodoc
class _$ActiveStudentModelCopyWithImpl<$Res>
    implements $ActiveStudentModelCopyWith<$Res> {
  _$ActiveStudentModelCopyWithImpl(this._self, this._then);

  final ActiveStudentModel _self;
  final $Res Function(ActiveStudentModel) _then;

/// Create a copy of ActiveStudentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? email = freezed,Object? github = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,github: freezed == github ? _self.github : github // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ActiveStudentModel].
extension ActiveStudentModelPatterns on ActiveStudentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveStudentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveStudentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveStudentModel value)  $default,){
final _that = this;
switch (_that) {
case _ActiveStudentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveStudentModel value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveStudentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String lastName,  String? email,  String? github)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveStudentModel() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.email,_that.github);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String lastName,  String? email,  String? github)  $default,) {final _that = this;
switch (_that) {
case _ActiveStudentModel():
return $default(_that.id,_that.firstName,_that.lastName,_that.email,_that.github);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String lastName,  String? email,  String? github)?  $default,) {final _that = this;
switch (_that) {
case _ActiveStudentModel() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.email,_that.github);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActiveStudentModel implements ActiveStudentModel {
  const _ActiveStudentModel({required this.id, @JsonKey(name: 'first_name') required this.firstName, @JsonKey(name: 'last_name') required this.lastName, this.email, this.github});
  factory _ActiveStudentModel.fromJson(Map<String, dynamic> json) => _$ActiveStudentModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'first_name') final  String firstName;
@override@JsonKey(name: 'last_name') final  String lastName;
@override final  String? email;
@override final  String? github;

/// Create a copy of ActiveStudentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveStudentModelCopyWith<_ActiveStudentModel> get copyWith => __$ActiveStudentModelCopyWithImpl<_ActiveStudentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActiveStudentModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveStudentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email)&&(identical(other.github, github) || other.github == github));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,firstName,lastName,email,github);

@override
String toString() {
  return 'ActiveStudentModel(id: $id, firstName: $firstName, lastName: $lastName, email: $email, github: $github)';
}


}

/// @nodoc
abstract mixin class _$ActiveStudentModelCopyWith<$Res> implements $ActiveStudentModelCopyWith<$Res> {
  factory _$ActiveStudentModelCopyWith(_ActiveStudentModel value, $Res Function(_ActiveStudentModel) _then) = __$ActiveStudentModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'first_name') String firstName,@JsonKey(name: 'last_name') String lastName, String? email, String? github
});




}
/// @nodoc
class __$ActiveStudentModelCopyWithImpl<$Res>
    implements _$ActiveStudentModelCopyWith<$Res> {
  __$ActiveStudentModelCopyWithImpl(this._self, this._then);

  final _ActiveStudentModel _self;
  final $Res Function(_ActiveStudentModel) _then;

/// Create a copy of ActiveStudentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? email = freezed,Object? github = freezed,}) {
  return _then(_ActiveStudentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,github: freezed == github ? _self.github : github // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
