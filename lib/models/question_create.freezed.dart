// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_create.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionCreate {

 String get title; String get body; int get departmentFrom; int get departmentTo; String get status; int get userId; int get productId; int get tagId;
/// Create a copy of QuestionCreate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionCreateCopyWith<QuestionCreate> get copyWith => _$QuestionCreateCopyWithImpl<QuestionCreate>(this as QuestionCreate, _$identity);

  /// Serializes this QuestionCreate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionCreate&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.departmentFrom, departmentFrom) || other.departmentFrom == departmentFrom)&&(identical(other.departmentTo, departmentTo) || other.departmentTo == departmentTo)&&(identical(other.status, status) || other.status == status)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.tagId, tagId) || other.tagId == tagId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,body,departmentFrom,departmentTo,status,userId,productId,tagId);

@override
String toString() {
  return 'QuestionCreate(title: $title, body: $body, departmentFrom: $departmentFrom, departmentTo: $departmentTo, status: $status, userId: $userId, productId: $productId, tagId: $tagId)';
}


}

/// @nodoc
abstract mixin class $QuestionCreateCopyWith<$Res>  {
  factory $QuestionCreateCopyWith(QuestionCreate value, $Res Function(QuestionCreate) _then) = _$QuestionCreateCopyWithImpl;
@useResult
$Res call({
 String title, String body, int departmentFrom, int departmentTo, String status, int userId, int productId, int tagId
});




}
/// @nodoc
class _$QuestionCreateCopyWithImpl<$Res>
    implements $QuestionCreateCopyWith<$Res> {
  _$QuestionCreateCopyWithImpl(this._self, this._then);

  final QuestionCreate _self;
  final $Res Function(QuestionCreate) _then;

/// Create a copy of QuestionCreate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? body = null,Object? departmentFrom = null,Object? departmentTo = null,Object? status = null,Object? userId = null,Object? productId = null,Object? tagId = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,departmentFrom: null == departmentFrom ? _self.departmentFrom : departmentFrom // ignore: cast_nullable_to_non_nullable
as int,departmentTo: null == departmentTo ? _self.departmentTo : departmentTo // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,tagId: null == tagId ? _self.tagId : tagId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionCreate].
extension QuestionCreatePatterns on QuestionCreate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionCreate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionCreate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionCreate value)  $default,){
final _that = this;
switch (_that) {
case _QuestionCreate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionCreate value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionCreate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String body,  int departmentFrom,  int departmentTo,  String status,  int userId,  int productId,  int tagId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionCreate() when $default != null:
return $default(_that.title,_that.body,_that.departmentFrom,_that.departmentTo,_that.status,_that.userId,_that.productId,_that.tagId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String body,  int departmentFrom,  int departmentTo,  String status,  int userId,  int productId,  int tagId)  $default,) {final _that = this;
switch (_that) {
case _QuestionCreate():
return $default(_that.title,_that.body,_that.departmentFrom,_that.departmentTo,_that.status,_that.userId,_that.productId,_that.tagId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String body,  int departmentFrom,  int departmentTo,  String status,  int userId,  int productId,  int tagId)?  $default,) {final _that = this;
switch (_that) {
case _QuestionCreate() when $default != null:
return $default(_that.title,_that.body,_that.departmentFrom,_that.departmentTo,_that.status,_that.userId,_that.productId,_that.tagId);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _QuestionCreate implements QuestionCreate {
  const _QuestionCreate({required this.title, required this.body, required this.departmentFrom, required this.departmentTo, this.status = 'open', required this.userId, required this.productId, required this.tagId});
  factory _QuestionCreate.fromJson(Map<String, dynamic> json) => _$QuestionCreateFromJson(json);

@override final  String title;
@override final  String body;
@override final  int departmentFrom;
@override final  int departmentTo;
@override@JsonKey() final  String status;
@override final  int userId;
@override final  int productId;
@override final  int tagId;

/// Create a copy of QuestionCreate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionCreateCopyWith<_QuestionCreate> get copyWith => __$QuestionCreateCopyWithImpl<_QuestionCreate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionCreateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionCreate&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.departmentFrom, departmentFrom) || other.departmentFrom == departmentFrom)&&(identical(other.departmentTo, departmentTo) || other.departmentTo == departmentTo)&&(identical(other.status, status) || other.status == status)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.tagId, tagId) || other.tagId == tagId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,body,departmentFrom,departmentTo,status,userId,productId,tagId);

@override
String toString() {
  return 'QuestionCreate(title: $title, body: $body, departmentFrom: $departmentFrom, departmentTo: $departmentTo, status: $status, userId: $userId, productId: $productId, tagId: $tagId)';
}


}

/// @nodoc
abstract mixin class _$QuestionCreateCopyWith<$Res> implements $QuestionCreateCopyWith<$Res> {
  factory _$QuestionCreateCopyWith(_QuestionCreate value, $Res Function(_QuestionCreate) _then) = __$QuestionCreateCopyWithImpl;
@override @useResult
$Res call({
 String title, String body, int departmentFrom, int departmentTo, String status, int userId, int productId, int tagId
});




}
/// @nodoc
class __$QuestionCreateCopyWithImpl<$Res>
    implements _$QuestionCreateCopyWith<$Res> {
  __$QuestionCreateCopyWithImpl(this._self, this._then);

  final _QuestionCreate _self;
  final $Res Function(_QuestionCreate) _then;

/// Create a copy of QuestionCreate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? body = null,Object? departmentFrom = null,Object? departmentTo = null,Object? status = null,Object? userId = null,Object? productId = null,Object? tagId = null,}) {
  return _then(_QuestionCreate(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,departmentFrom: null == departmentFrom ? _self.departmentFrom : departmentFrom // ignore: cast_nullable_to_non_nullable
as int,departmentTo: null == departmentTo ? _self.departmentTo : departmentTo // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,tagId: null == tagId ? _self.tagId : tagId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
