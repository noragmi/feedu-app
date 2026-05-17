// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentInfoModel {

 String get id;@JsonKey(name: 'first_name') String get firstName;@JsonKey(name: 'last_name') String get lastName;@JsonKey(name: 'national_id') String get nationalId;
/// Create a copy of StudentInfoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentInfoModelCopyWith<StudentInfoModel> get copyWith => _$StudentInfoModelCopyWithImpl<StudentInfoModel>(this as StudentInfoModel, _$identity);

  /// Serializes this StudentInfoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentInfoModel&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.nationalId, nationalId) || other.nationalId == nationalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,firstName,lastName,nationalId);

@override
String toString() {
  return 'StudentInfoModel(id: $id, firstName: $firstName, lastName: $lastName, nationalId: $nationalId)';
}


}

/// @nodoc
abstract mixin class $StudentInfoModelCopyWith<$Res>  {
  factory $StudentInfoModelCopyWith(StudentInfoModel value, $Res Function(StudentInfoModel) _then) = _$StudentInfoModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'first_name') String firstName,@JsonKey(name: 'last_name') String lastName,@JsonKey(name: 'national_id') String nationalId
});




}
/// @nodoc
class _$StudentInfoModelCopyWithImpl<$Res>
    implements $StudentInfoModelCopyWith<$Res> {
  _$StudentInfoModelCopyWithImpl(this._self, this._then);

  final StudentInfoModel _self;
  final $Res Function(StudentInfoModel) _then;

/// Create a copy of StudentInfoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? nationalId = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,nationalId: null == nationalId ? _self.nationalId : nationalId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentInfoModel].
extension StudentInfoModelPatterns on StudentInfoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentInfoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentInfoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentInfoModel value)  $default,){
final _that = this;
switch (_that) {
case _StudentInfoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentInfoModel value)?  $default,){
final _that = this;
switch (_that) {
case _StudentInfoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String lastName, @JsonKey(name: 'national_id')  String nationalId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentInfoModel() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.nationalId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String lastName, @JsonKey(name: 'national_id')  String nationalId)  $default,) {final _that = this;
switch (_that) {
case _StudentInfoModel():
return $default(_that.id,_that.firstName,_that.lastName,_that.nationalId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'first_name')  String firstName, @JsonKey(name: 'last_name')  String lastName, @JsonKey(name: 'national_id')  String nationalId)?  $default,) {final _that = this;
switch (_that) {
case _StudentInfoModel() when $default != null:
return $default(_that.id,_that.firstName,_that.lastName,_that.nationalId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentInfoModel implements StudentInfoModel {
  const _StudentInfoModel({required this.id, @JsonKey(name: 'first_name') required this.firstName, @JsonKey(name: 'last_name') required this.lastName, @JsonKey(name: 'national_id') required this.nationalId});
  factory _StudentInfoModel.fromJson(Map<String, dynamic> json) => _$StudentInfoModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'first_name') final  String firstName;
@override@JsonKey(name: 'last_name') final  String lastName;
@override@JsonKey(name: 'national_id') final  String nationalId;

/// Create a copy of StudentInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentInfoModelCopyWith<_StudentInfoModel> get copyWith => __$StudentInfoModelCopyWithImpl<_StudentInfoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentInfoModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentInfoModel&&(identical(other.id, id) || other.id == id)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.nationalId, nationalId) || other.nationalId == nationalId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,firstName,lastName,nationalId);

@override
String toString() {
  return 'StudentInfoModel(id: $id, firstName: $firstName, lastName: $lastName, nationalId: $nationalId)';
}


}

/// @nodoc
abstract mixin class _$StudentInfoModelCopyWith<$Res> implements $StudentInfoModelCopyWith<$Res> {
  factory _$StudentInfoModelCopyWith(_StudentInfoModel value, $Res Function(_StudentInfoModel) _then) = __$StudentInfoModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'first_name') String firstName,@JsonKey(name: 'last_name') String lastName,@JsonKey(name: 'national_id') String nationalId
});




}
/// @nodoc
class __$StudentInfoModelCopyWithImpl<$Res>
    implements _$StudentInfoModelCopyWith<$Res> {
  __$StudentInfoModelCopyWithImpl(this._self, this._then);

  final _StudentInfoModel _self;
  final $Res Function(_StudentInfoModel) _then;

/// Create a copy of StudentInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? firstName = null,Object? lastName = null,Object? nationalId = null,}) {
  return _then(_StudentInfoModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,nationalId: null == nationalId ? _self.nationalId : nationalId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
