// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Question {

 int get id; int get rowNumber; String get body; String get departmentFrom; String get departmentTo; String get status; int? get createdAt; int? get updatedAt; String get tagName; Product get productInfo; User get userInfo; List<Answer>? get answers;
/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionCopyWith<Question> get copyWith => _$QuestionCopyWithImpl<Question>(this as Question, _$identity);

  /// Serializes this Question to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Question&&(identical(other.id, id) || other.id == id)&&(identical(other.rowNumber, rowNumber) || other.rowNumber == rowNumber)&&(identical(other.body, body) || other.body == body)&&(identical(other.departmentFrom, departmentFrom) || other.departmentFrom == departmentFrom)&&(identical(other.departmentTo, departmentTo) || other.departmentTo == departmentTo)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.tagName, tagName) || other.tagName == tagName)&&(identical(other.productInfo, productInfo) || other.productInfo == productInfo)&&(identical(other.userInfo, userInfo) || other.userInfo == userInfo)&&const DeepCollectionEquality().equals(other.answers, answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,rowNumber,body,departmentFrom,departmentTo,status,createdAt,updatedAt,tagName,productInfo,userInfo,const DeepCollectionEquality().hash(answers));

@override
String toString() {
  return 'Question(id: $id, rowNumber: $rowNumber, body: $body, departmentFrom: $departmentFrom, departmentTo: $departmentTo, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, tagName: $tagName, productInfo: $productInfo, userInfo: $userInfo, answers: $answers)';
}


}

/// @nodoc
abstract mixin class $QuestionCopyWith<$Res>  {
  factory $QuestionCopyWith(Question value, $Res Function(Question) _then) = _$QuestionCopyWithImpl;
@useResult
$Res call({
 int id, int rowNumber, String body, String departmentFrom, String departmentTo, String status, int? createdAt, int? updatedAt, String tagName, Product productInfo, User userInfo, List<Answer>? answers
});


$ProductCopyWith<$Res> get productInfo;$UserCopyWith<$Res> get userInfo;

}
/// @nodoc
class _$QuestionCopyWithImpl<$Res>
    implements $QuestionCopyWith<$Res> {
  _$QuestionCopyWithImpl(this._self, this._then);

  final Question _self;
  final $Res Function(Question) _then;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rowNumber = null,Object? body = null,Object? departmentFrom = null,Object? departmentTo = null,Object? status = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? tagName = null,Object? productInfo = null,Object? userInfo = null,Object? answers = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,rowNumber: null == rowNumber ? _self.rowNumber : rowNumber // ignore: cast_nullable_to_non_nullable
as int,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,departmentFrom: null == departmentFrom ? _self.departmentFrom : departmentFrom // ignore: cast_nullable_to_non_nullable
as String,departmentTo: null == departmentTo ? _self.departmentTo : departmentTo // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,tagName: null == tagName ? _self.tagName : tagName // ignore: cast_nullable_to_non_nullable
as String,productInfo: null == productInfo ? _self.productInfo : productInfo // ignore: cast_nullable_to_non_nullable
as Product,userInfo: null == userInfo ? _self.userInfo : userInfo // ignore: cast_nullable_to_non_nullable
as User,answers: freezed == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<Answer>?,
  ));
}
/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get productInfo {
  
  return $ProductCopyWith<$Res>(_self.productInfo, (value) {
    return _then(_self.copyWith(productInfo: value));
  });
}/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get userInfo {
  
  return $UserCopyWith<$Res>(_self.userInfo, (value) {
    return _then(_self.copyWith(userInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [Question].
extension QuestionPatterns on Question {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Question value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Question() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Question value)  $default,){
final _that = this;
switch (_that) {
case _Question():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Question value)?  $default,){
final _that = this;
switch (_that) {
case _Question() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int rowNumber,  String body,  String departmentFrom,  String departmentTo,  String status,  int? createdAt,  int? updatedAt,  String tagName,  Product productInfo,  User userInfo,  List<Answer>? answers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Question() when $default != null:
return $default(_that.id,_that.rowNumber,_that.body,_that.departmentFrom,_that.departmentTo,_that.status,_that.createdAt,_that.updatedAt,_that.tagName,_that.productInfo,_that.userInfo,_that.answers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int rowNumber,  String body,  String departmentFrom,  String departmentTo,  String status,  int? createdAt,  int? updatedAt,  String tagName,  Product productInfo,  User userInfo,  List<Answer>? answers)  $default,) {final _that = this;
switch (_that) {
case _Question():
return $default(_that.id,_that.rowNumber,_that.body,_that.departmentFrom,_that.departmentTo,_that.status,_that.createdAt,_that.updatedAt,_that.tagName,_that.productInfo,_that.userInfo,_that.answers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int rowNumber,  String body,  String departmentFrom,  String departmentTo,  String status,  int? createdAt,  int? updatedAt,  String tagName,  Product productInfo,  User userInfo,  List<Answer>? answers)?  $default,) {final _that = this;
switch (_that) {
case _Question() when $default != null:
return $default(_that.id,_that.rowNumber,_that.body,_that.departmentFrom,_that.departmentTo,_that.status,_that.createdAt,_that.updatedAt,_that.tagName,_that.productInfo,_that.userInfo,_that.answers);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _Question implements Question {
  const _Question({required this.id, required this.rowNumber, required this.body, required this.departmentFrom, required this.departmentTo, required this.status, this.createdAt, this.updatedAt, required this.tagName, required this.productInfo, required this.userInfo, final  List<Answer>? answers}): _answers = answers;
  factory _Question.fromJson(Map<String, dynamic> json) => _$QuestionFromJson(json);

@override final  int id;
@override final  int rowNumber;
@override final  String body;
@override final  String departmentFrom;
@override final  String departmentTo;
@override final  String status;
@override final  int? createdAt;
@override final  int? updatedAt;
@override final  String tagName;
@override final  Product productInfo;
@override final  User userInfo;
 final  List<Answer>? _answers;
@override List<Answer>? get answers {
  final value = _answers;
  if (value == null) return null;
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionCopyWith<_Question> get copyWith => __$QuestionCopyWithImpl<_Question>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Question&&(identical(other.id, id) || other.id == id)&&(identical(other.rowNumber, rowNumber) || other.rowNumber == rowNumber)&&(identical(other.body, body) || other.body == body)&&(identical(other.departmentFrom, departmentFrom) || other.departmentFrom == departmentFrom)&&(identical(other.departmentTo, departmentTo) || other.departmentTo == departmentTo)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.tagName, tagName) || other.tagName == tagName)&&(identical(other.productInfo, productInfo) || other.productInfo == productInfo)&&(identical(other.userInfo, userInfo) || other.userInfo == userInfo)&&const DeepCollectionEquality().equals(other._answers, _answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,rowNumber,body,departmentFrom,departmentTo,status,createdAt,updatedAt,tagName,productInfo,userInfo,const DeepCollectionEquality().hash(_answers));

@override
String toString() {
  return 'Question(id: $id, rowNumber: $rowNumber, body: $body, departmentFrom: $departmentFrom, departmentTo: $departmentTo, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, tagName: $tagName, productInfo: $productInfo, userInfo: $userInfo, answers: $answers)';
}


}

/// @nodoc
abstract mixin class _$QuestionCopyWith<$Res> implements $QuestionCopyWith<$Res> {
  factory _$QuestionCopyWith(_Question value, $Res Function(_Question) _then) = __$QuestionCopyWithImpl;
@override @useResult
$Res call({
 int id, int rowNumber, String body, String departmentFrom, String departmentTo, String status, int? createdAt, int? updatedAt, String tagName, Product productInfo, User userInfo, List<Answer>? answers
});


@override $ProductCopyWith<$Res> get productInfo;@override $UserCopyWith<$Res> get userInfo;

}
/// @nodoc
class __$QuestionCopyWithImpl<$Res>
    implements _$QuestionCopyWith<$Res> {
  __$QuestionCopyWithImpl(this._self, this._then);

  final _Question _self;
  final $Res Function(_Question) _then;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rowNumber = null,Object? body = null,Object? departmentFrom = null,Object? departmentTo = null,Object? status = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? tagName = null,Object? productInfo = null,Object? userInfo = null,Object? answers = freezed,}) {
  return _then(_Question(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,rowNumber: null == rowNumber ? _self.rowNumber : rowNumber // ignore: cast_nullable_to_non_nullable
as int,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,departmentFrom: null == departmentFrom ? _self.departmentFrom : departmentFrom // ignore: cast_nullable_to_non_nullable
as String,departmentTo: null == departmentTo ? _self.departmentTo : departmentTo // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,tagName: null == tagName ? _self.tagName : tagName // ignore: cast_nullable_to_non_nullable
as String,productInfo: null == productInfo ? _self.productInfo : productInfo // ignore: cast_nullable_to_non_nullable
as Product,userInfo: null == userInfo ? _self.userInfo : userInfo // ignore: cast_nullable_to_non_nullable
as User,answers: freezed == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<Answer>?,
  ));
}

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get productInfo {
  
  return $ProductCopyWith<$Res>(_self.productInfo, (value) {
    return _then(_self.copyWith(productInfo: value));
  });
}/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get userInfo {
  
  return $UserCopyWith<$Res>(_self.userInfo, (value) {
    return _then(_self.copyWith(userInfo: value));
  });
}
}

// dart format on
