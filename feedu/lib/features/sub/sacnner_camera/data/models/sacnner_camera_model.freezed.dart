// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sacnner_camera_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SacnnerCameraModel {

 String get qrCodeValueScanned;
/// Create a copy of SacnnerCameraModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SacnnerCameraModelCopyWith<SacnnerCameraModel> get copyWith => _$SacnnerCameraModelCopyWithImpl<SacnnerCameraModel>(this as SacnnerCameraModel, _$identity);

  /// Serializes this SacnnerCameraModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SacnnerCameraModel&&(identical(other.qrCodeValueScanned, qrCodeValueScanned) || other.qrCodeValueScanned == qrCodeValueScanned));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qrCodeValueScanned);

@override
String toString() {
  return 'SacnnerCameraModel(qrCodeValueScanned: $qrCodeValueScanned)';
}


}

/// @nodoc
abstract mixin class $SacnnerCameraModelCopyWith<$Res>  {
  factory $SacnnerCameraModelCopyWith(SacnnerCameraModel value, $Res Function(SacnnerCameraModel) _then) = _$SacnnerCameraModelCopyWithImpl;
@useResult
$Res call({
 String qrCodeValueScanned
});




}
/// @nodoc
class _$SacnnerCameraModelCopyWithImpl<$Res>
    implements $SacnnerCameraModelCopyWith<$Res> {
  _$SacnnerCameraModelCopyWithImpl(this._self, this._then);

  final SacnnerCameraModel _self;
  final $Res Function(SacnnerCameraModel) _then;

/// Create a copy of SacnnerCameraModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? qrCodeValueScanned = null,}) {
  return _then(_self.copyWith(
qrCodeValueScanned: null == qrCodeValueScanned ? _self.qrCodeValueScanned : qrCodeValueScanned // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SacnnerCameraModel].
extension SacnnerCameraModelPatterns on SacnnerCameraModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SacnnerCameraModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SacnnerCameraModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SacnnerCameraModel value)  $default,){
final _that = this;
switch (_that) {
case _SacnnerCameraModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SacnnerCameraModel value)?  $default,){
final _that = this;
switch (_that) {
case _SacnnerCameraModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String qrCodeValueScanned)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SacnnerCameraModel() when $default != null:
return $default(_that.qrCodeValueScanned);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String qrCodeValueScanned)  $default,) {final _that = this;
switch (_that) {
case _SacnnerCameraModel():
return $default(_that.qrCodeValueScanned);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String qrCodeValueScanned)?  $default,) {final _that = this;
switch (_that) {
case _SacnnerCameraModel() when $default != null:
return $default(_that.qrCodeValueScanned);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SacnnerCameraModel implements SacnnerCameraModel {
  const _SacnnerCameraModel({required this.qrCodeValueScanned});
  factory _SacnnerCameraModel.fromJson(Map<String, dynamic> json) => _$SacnnerCameraModelFromJson(json);

@override final  String qrCodeValueScanned;

/// Create a copy of SacnnerCameraModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SacnnerCameraModelCopyWith<_SacnnerCameraModel> get copyWith => __$SacnnerCameraModelCopyWithImpl<_SacnnerCameraModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SacnnerCameraModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SacnnerCameraModel&&(identical(other.qrCodeValueScanned, qrCodeValueScanned) || other.qrCodeValueScanned == qrCodeValueScanned));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qrCodeValueScanned);

@override
String toString() {
  return 'SacnnerCameraModel(qrCodeValueScanned: $qrCodeValueScanned)';
}


}

/// @nodoc
abstract mixin class _$SacnnerCameraModelCopyWith<$Res> implements $SacnnerCameraModelCopyWith<$Res> {
  factory _$SacnnerCameraModelCopyWith(_SacnnerCameraModel value, $Res Function(_SacnnerCameraModel) _then) = __$SacnnerCameraModelCopyWithImpl;
@override @useResult
$Res call({
 String qrCodeValueScanned
});




}
/// @nodoc
class __$SacnnerCameraModelCopyWithImpl<$Res>
    implements _$SacnnerCameraModelCopyWith<$Res> {
  __$SacnnerCameraModelCopyWithImpl(this._self, this._then);

  final _SacnnerCameraModel _self;
  final $Res Function(_SacnnerCameraModel) _then;

/// Create a copy of SacnnerCameraModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? qrCodeValueScanned = null,}) {
  return _then(_SacnnerCameraModel(
qrCodeValueScanned: null == qrCodeValueScanned ? _self.qrCodeValueScanned : qrCodeValueScanned // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
