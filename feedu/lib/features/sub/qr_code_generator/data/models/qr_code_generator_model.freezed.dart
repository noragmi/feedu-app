// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'qr_code_generator_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QrCodeGeneratorModel {

 String get idClassRoom;
/// Create a copy of QrCodeGeneratorModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QrCodeGeneratorModelCopyWith<QrCodeGeneratorModel> get copyWith => _$QrCodeGeneratorModelCopyWithImpl<QrCodeGeneratorModel>(this as QrCodeGeneratorModel, _$identity);

  /// Serializes this QrCodeGeneratorModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QrCodeGeneratorModel&&(identical(other.idClassRoom, idClassRoom) || other.idClassRoom == idClassRoom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,idClassRoom);

@override
String toString() {
  return 'QrCodeGeneratorModel(idClassRoom: $idClassRoom)';
}


}

/// @nodoc
abstract mixin class $QrCodeGeneratorModelCopyWith<$Res>  {
  factory $QrCodeGeneratorModelCopyWith(QrCodeGeneratorModel value, $Res Function(QrCodeGeneratorModel) _then) = _$QrCodeGeneratorModelCopyWithImpl;
@useResult
$Res call({
 String idClassRoom
});




}
/// @nodoc
class _$QrCodeGeneratorModelCopyWithImpl<$Res>
    implements $QrCodeGeneratorModelCopyWith<$Res> {
  _$QrCodeGeneratorModelCopyWithImpl(this._self, this._then);

  final QrCodeGeneratorModel _self;
  final $Res Function(QrCodeGeneratorModel) _then;

/// Create a copy of QrCodeGeneratorModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? idClassRoom = null,}) {
  return _then(_self.copyWith(
idClassRoom: null == idClassRoom ? _self.idClassRoom : idClassRoom // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [QrCodeGeneratorModel].
extension QrCodeGeneratorModelPatterns on QrCodeGeneratorModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QrCodeGeneratorModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QrCodeGeneratorModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QrCodeGeneratorModel value)  $default,){
final _that = this;
switch (_that) {
case _QrCodeGeneratorModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QrCodeGeneratorModel value)?  $default,){
final _that = this;
switch (_that) {
case _QrCodeGeneratorModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String idClassRoom)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QrCodeGeneratorModel() when $default != null:
return $default(_that.idClassRoom);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String idClassRoom)  $default,) {final _that = this;
switch (_that) {
case _QrCodeGeneratorModel():
return $default(_that.idClassRoom);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String idClassRoom)?  $default,) {final _that = this;
switch (_that) {
case _QrCodeGeneratorModel() when $default != null:
return $default(_that.idClassRoom);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QrCodeGeneratorModel implements QrCodeGeneratorModel {
  const _QrCodeGeneratorModel({required this.idClassRoom});
  factory _QrCodeGeneratorModel.fromJson(Map<String, dynamic> json) => _$QrCodeGeneratorModelFromJson(json);

@override final  String idClassRoom;

/// Create a copy of QrCodeGeneratorModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QrCodeGeneratorModelCopyWith<_QrCodeGeneratorModel> get copyWith => __$QrCodeGeneratorModelCopyWithImpl<_QrCodeGeneratorModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QrCodeGeneratorModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QrCodeGeneratorModel&&(identical(other.idClassRoom, idClassRoom) || other.idClassRoom == idClassRoom));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,idClassRoom);

@override
String toString() {
  return 'QrCodeGeneratorModel(idClassRoom: $idClassRoom)';
}


}

/// @nodoc
abstract mixin class _$QrCodeGeneratorModelCopyWith<$Res> implements $QrCodeGeneratorModelCopyWith<$Res> {
  factory _$QrCodeGeneratorModelCopyWith(_QrCodeGeneratorModel value, $Res Function(_QrCodeGeneratorModel) _then) = __$QrCodeGeneratorModelCopyWithImpl;
@override @useResult
$Res call({
 String idClassRoom
});




}
/// @nodoc
class __$QrCodeGeneratorModelCopyWithImpl<$Res>
    implements _$QrCodeGeneratorModelCopyWith<$Res> {
  __$QrCodeGeneratorModelCopyWithImpl(this._self, this._then);

  final _QrCodeGeneratorModel _self;
  final $Res Function(_QrCodeGeneratorModel) _then;

/// Create a copy of QrCodeGeneratorModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? idClassRoom = null,}) {
  return _then(_QrCodeGeneratorModel(
idClassRoom: null == idClassRoom ? _self.idClassRoom : idClassRoom // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
