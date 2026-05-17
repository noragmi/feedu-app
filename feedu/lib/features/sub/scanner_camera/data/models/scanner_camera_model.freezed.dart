// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scanner_camera_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScannerCameraModel {

 String get qrCodeValueScanned;
/// Create a copy of ScannerCameraModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScannerCameraModelCopyWith<ScannerCameraModel> get copyWith => _$ScannerCameraModelCopyWithImpl<ScannerCameraModel>(this as ScannerCameraModel, _$identity);

  /// Serializes this ScannerCameraModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScannerCameraModel&&(identical(other.qrCodeValueScanned, qrCodeValueScanned) || other.qrCodeValueScanned == qrCodeValueScanned));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qrCodeValueScanned);

@override
String toString() {
  return 'ScannerCameraModel(qrCodeValueScanned: $qrCodeValueScanned)';
}


}

/// @nodoc
abstract mixin class $ScannerCameraModelCopyWith<$Res>  {
  factory $ScannerCameraModelCopyWith(ScannerCameraModel value, $Res Function(ScannerCameraModel) _then) = _$ScannerCameraModelCopyWithImpl;
@useResult
$Res call({
 String qrCodeValueScanned
});




}
/// @nodoc
class _$ScannerCameraModelCopyWithImpl<$Res>
    implements $ScannerCameraModelCopyWith<$Res> {
  _$ScannerCameraModelCopyWithImpl(this._self, this._then);

  final ScannerCameraModel _self;
  final $Res Function(ScannerCameraModel) _then;

/// Create a copy of ScannerCameraModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? qrCodeValueScanned = null,}) {
  return _then(_self.copyWith(
qrCodeValueScanned: null == qrCodeValueScanned ? _self.qrCodeValueScanned : qrCodeValueScanned // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ScannerCameraModel].
extension ScannerCameraModelPatterns on ScannerCameraModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScannerCameraModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScannerCameraModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScannerCameraModel value)  $default,){
final _that = this;
switch (_that) {
case _ScannerCameraModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScannerCameraModel value)?  $default,){
final _that = this;
switch (_that) {
case _ScannerCameraModel() when $default != null:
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
case _ScannerCameraModel() when $default != null:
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
case _ScannerCameraModel():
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
case _ScannerCameraModel() when $default != null:
return $default(_that.qrCodeValueScanned);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScannerCameraModel implements ScannerCameraModel {
  const _ScannerCameraModel({required this.qrCodeValueScanned});
  factory _ScannerCameraModel.fromJson(Map<String, dynamic> json) => _$ScannerCameraModelFromJson(json);

@override final  String qrCodeValueScanned;

/// Create a copy of ScannerCameraModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScannerCameraModelCopyWith<_ScannerCameraModel> get copyWith => __$ScannerCameraModelCopyWithImpl<_ScannerCameraModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScannerCameraModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScannerCameraModel&&(identical(other.qrCodeValueScanned, qrCodeValueScanned) || other.qrCodeValueScanned == qrCodeValueScanned));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,qrCodeValueScanned);

@override
String toString() {
  return 'ScannerCameraModel(qrCodeValueScanned: $qrCodeValueScanned)';
}


}

/// @nodoc
abstract mixin class _$ScannerCameraModelCopyWith<$Res> implements $ScannerCameraModelCopyWith<$Res> {
  factory _$ScannerCameraModelCopyWith(_ScannerCameraModel value, $Res Function(_ScannerCameraModel) _then) = __$ScannerCameraModelCopyWithImpl;
@override @useResult
$Res call({
 String qrCodeValueScanned
});




}
/// @nodoc
class __$ScannerCameraModelCopyWithImpl<$Res>
    implements _$ScannerCameraModelCopyWith<$Res> {
  __$ScannerCameraModelCopyWithImpl(this._self, this._then);

  final _ScannerCameraModel _self;
  final $Res Function(_ScannerCameraModel) _then;

/// Create a copy of ScannerCameraModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? qrCodeValueScanned = null,}) {
  return _then(_ScannerCameraModel(
qrCodeValueScanned: null == qrCodeValueScanned ? _self.qrCodeValueScanned : qrCodeValueScanned // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
