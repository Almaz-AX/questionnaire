// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'answer_create.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AnswerCreate {

 String get body; int get departmentTo; int get questionId; int get userId;
/// Create a copy of AnswerCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnswerCreateCopyWith<AnswerCreate> get copyWith => _$AnswerCreateCopyWithImpl<AnswerCreate>(this as AnswerCreate, _$identity);

  /// Serializes this AnswerCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnswerCreate&&(identical(other.body, body) || other.body == body)&&(identical(other.departmentTo, departmentTo) || other.departmentTo == departmentTo)&&(identical(other.questionId, questionId) || other.questionId == questionId)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,body,departmentTo,questionId,userId);

@override
String toString() {
  return 'AnswerCreate(body: $body, departmentTo: $departmentTo, questionId: $questionId, userId: $userId)';
}


}

/// @nodoc
abstract mixin class $AnswerCreateCopyWith<$Res>  {
  factory $AnswerCreateCopyWith(AnswerCreate value, $Res Function(AnswerCreate) _then) = _$AnswerCreateCopyWithImpl;
@useResult
$Res call({
 String body, int departmentTo, int questionId, int userId
});




}
/// @nodoc
class _$AnswerCreateCopyWithImpl<$Res>
    implements $AnswerCreateCopyWith<$Res> {
  _$AnswerCreateCopyWithImpl(this._self, this._then);

  final AnswerCreate _self;
  final $Res Function(AnswerCreate) _then;

/// Create a copy of AnswerCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? body = null,Object? departmentTo = null,Object? questionId = null,Object? userId = null,}) {
  return _then(_self.copyWith(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,departmentTo: null == departmentTo ? _self.departmentTo : departmentTo // ignore: cast_nullable_to_non_nullable
as int,questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AnswerCreate].
extension AnswerCreatePatterns on AnswerCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnswerCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnswerCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnswerCreate value)  $default,){
final _that = this;
switch (_that) {
case _AnswerCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnswerCreate value)?  $default,){
final _that = this;
switch (_that) {
case _AnswerCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String body,  int departmentTo,  int questionId,  int userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnswerCreate() when $default != null:
return $default(_that.body,_that.departmentTo,_that.questionId,_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String body,  int departmentTo,  int questionId,  int userId)  $default,) {final _that = this;
switch (_that) {
case _AnswerCreate():
return $default(_that.body,_that.departmentTo,_that.questionId,_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String body,  int departmentTo,  int questionId,  int userId)?  $default,) {final _that = this;
switch (_that) {
case _AnswerCreate() when $default != null:
return $default(_that.body,_that.departmentTo,_that.questionId,_that.userId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _AnswerCreate implements AnswerCreate {
  const _AnswerCreate({required this.body, required this.departmentTo, required this.questionId, required this.userId});
  factory _AnswerCreate.fromJson(Map<String, dynamic> json) => _$AnswerCreateFromJson(json);

@override final  String body;
@override final  int departmentTo;
@override final  int questionId;
@override final  int userId;

/// Create a copy of AnswerCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnswerCreateCopyWith<_AnswerCreate> get copyWith => __$AnswerCreateCopyWithImpl<_AnswerCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnswerCreateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnswerCreate&&(identical(other.body, body) || other.body == body)&&(identical(other.departmentTo, departmentTo) || other.departmentTo == departmentTo)&&(identical(other.questionId, questionId) || other.questionId == questionId)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,body,departmentTo,questionId,userId);

@override
String toString() {
  return 'AnswerCreate(body: $body, departmentTo: $departmentTo, questionId: $questionId, userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$AnswerCreateCopyWith<$Res> implements $AnswerCreateCopyWith<$Res> {
  factory _$AnswerCreateCopyWith(_AnswerCreate value, $Res Function(_AnswerCreate) _then) = __$AnswerCreateCopyWithImpl;
@override @useResult
$Res call({
 String body, int departmentTo, int questionId, int userId
});




}
/// @nodoc
class __$AnswerCreateCopyWithImpl<$Res>
    implements _$AnswerCreateCopyWith<$Res> {
  __$AnswerCreateCopyWithImpl(this._self, this._then);

  final _AnswerCreate _self;
  final $Res Function(_AnswerCreate) _then;

/// Create a copy of AnswerCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? body = null,Object? departmentTo = null,Object? questionId = null,Object? userId = null,}) {
  return _then(_AnswerCreate(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,departmentTo: null == departmentTo ? _self.departmentTo : departmentTo // ignore: cast_nullable_to_non_nullable
as int,questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
