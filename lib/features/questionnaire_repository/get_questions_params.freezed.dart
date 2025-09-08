// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_questions_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetQuestionsParams {

@JsonKey(includeIfNull: false) int? get userId;@JsonKey(includeIfNull: false) int? get departmentId; int get limit;//max 100
 int get offset;@JsonKey(includeIfNull: false) String? get productName;@JsonKey(includeIfNull: false) int? get productNumber;@JsonKey(includeIfNull: false) String? get departmentFrom;@JsonKey(includeIfNull: false) String? get authorFio;@JsonKey(includeIfNull: false) Status? get status;@JsonKey(includeIfNull: false) SortBy? get sortBy;@JsonKey(includeIfNull: false) SortDir? get sortDir;@JsonKey(includeIfNull: false) int? get dateFrom;@JsonKey(includeIfNull: false) int? get dateTo;
/// Create a copy of GetQuestionsParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetQuestionsParamsCopyWith<GetQuestionsParams> get copyWith => _$GetQuestionsParamsCopyWithImpl<GetQuestionsParams>(this as GetQuestionsParams, _$identity);

  /// Serializes this GetQuestionsParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetQuestionsParams&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.productNumber, productNumber) || other.productNumber == productNumber)&&(identical(other.departmentFrom, departmentFrom) || other.departmentFrom == departmentFrom)&&(identical(other.authorFio, authorFio) || other.authorFio == authorFio)&&(identical(other.status, status) || other.status == status)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.sortDir, sortDir) || other.sortDir == sortDir)&&(identical(other.dateFrom, dateFrom) || other.dateFrom == dateFrom)&&(identical(other.dateTo, dateTo) || other.dateTo == dateTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,departmentId,limit,offset,productName,productNumber,departmentFrom,authorFio,status,sortBy,sortDir,dateFrom,dateTo);

@override
String toString() {
  return 'GetQuestionsParams(userId: $userId, departmentId: $departmentId, limit: $limit, offset: $offset, productName: $productName, productNumber: $productNumber, departmentFrom: $departmentFrom, authorFio: $authorFio, status: $status, sortBy: $sortBy, sortDir: $sortDir, dateFrom: $dateFrom, dateTo: $dateTo)';
}


}

/// @nodoc
abstract mixin class $GetQuestionsParamsCopyWith<$Res>  {
  factory $GetQuestionsParamsCopyWith(GetQuestionsParams value, $Res Function(GetQuestionsParams) _then) = _$GetQuestionsParamsCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeIfNull: false) int? userId,@JsonKey(includeIfNull: false) int? departmentId, int limit, int offset,@JsonKey(includeIfNull: false) String? productName,@JsonKey(includeIfNull: false) int? productNumber,@JsonKey(includeIfNull: false) String? departmentFrom,@JsonKey(includeIfNull: false) String? authorFio,@JsonKey(includeIfNull: false) Status? status,@JsonKey(includeIfNull: false) SortBy? sortBy,@JsonKey(includeIfNull: false) SortDir? sortDir,@JsonKey(includeIfNull: false) int? dateFrom,@JsonKey(includeIfNull: false) int? dateTo
});




}
/// @nodoc
class _$GetQuestionsParamsCopyWithImpl<$Res>
    implements $GetQuestionsParamsCopyWith<$Res> {
  _$GetQuestionsParamsCopyWithImpl(this._self, this._then);

  final GetQuestionsParams _self;
  final $Res Function(GetQuestionsParams) _then;

/// Create a copy of GetQuestionsParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = freezed,Object? departmentId = freezed,Object? limit = null,Object? offset = null,Object? productName = freezed,Object? productNumber = freezed,Object? departmentFrom = freezed,Object? authorFio = freezed,Object? status = freezed,Object? sortBy = freezed,Object? sortDir = freezed,Object? dateFrom = freezed,Object? dateTo = freezed,}) {
  return _then(_self.copyWith(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,departmentId: freezed == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as int?,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,productNumber: freezed == productNumber ? _self.productNumber : productNumber // ignore: cast_nullable_to_non_nullable
as int?,departmentFrom: freezed == departmentFrom ? _self.departmentFrom : departmentFrom // ignore: cast_nullable_to_non_nullable
as String?,authorFio: freezed == authorFio ? _self.authorFio : authorFio // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as Status?,sortBy: freezed == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as SortBy?,sortDir: freezed == sortDir ? _self.sortDir : sortDir // ignore: cast_nullable_to_non_nullable
as SortDir?,dateFrom: freezed == dateFrom ? _self.dateFrom : dateFrom // ignore: cast_nullable_to_non_nullable
as int?,dateTo: freezed == dateTo ? _self.dateTo : dateTo // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [GetQuestionsParams].
extension GetQuestionsParamsPatterns on GetQuestionsParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GetQuestionsParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetQuestionsParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GetQuestionsParams value)  $default,){
final _that = this;
switch (_that) {
case _GetQuestionsParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GetQuestionsParams value)?  $default,){
final _that = this;
switch (_that) {
case _GetQuestionsParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  int? userId, @JsonKey(includeIfNull: false)  int? departmentId,  int limit,  int offset, @JsonKey(includeIfNull: false)  String? productName, @JsonKey(includeIfNull: false)  int? productNumber, @JsonKey(includeIfNull: false)  String? departmentFrom, @JsonKey(includeIfNull: false)  String? authorFio, @JsonKey(includeIfNull: false)  Status? status, @JsonKey(includeIfNull: false)  SortBy? sortBy, @JsonKey(includeIfNull: false)  SortDir? sortDir, @JsonKey(includeIfNull: false)  int? dateFrom, @JsonKey(includeIfNull: false)  int? dateTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetQuestionsParams() when $default != null:
return $default(_that.userId,_that.departmentId,_that.limit,_that.offset,_that.productName,_that.productNumber,_that.departmentFrom,_that.authorFio,_that.status,_that.sortBy,_that.sortDir,_that.dateFrom,_that.dateTo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  int? userId, @JsonKey(includeIfNull: false)  int? departmentId,  int limit,  int offset, @JsonKey(includeIfNull: false)  String? productName, @JsonKey(includeIfNull: false)  int? productNumber, @JsonKey(includeIfNull: false)  String? departmentFrom, @JsonKey(includeIfNull: false)  String? authorFio, @JsonKey(includeIfNull: false)  Status? status, @JsonKey(includeIfNull: false)  SortBy? sortBy, @JsonKey(includeIfNull: false)  SortDir? sortDir, @JsonKey(includeIfNull: false)  int? dateFrom, @JsonKey(includeIfNull: false)  int? dateTo)  $default,) {final _that = this;
switch (_that) {
case _GetQuestionsParams():
return $default(_that.userId,_that.departmentId,_that.limit,_that.offset,_that.productName,_that.productNumber,_that.departmentFrom,_that.authorFio,_that.status,_that.sortBy,_that.sortDir,_that.dateFrom,_that.dateTo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeIfNull: false)  int? userId, @JsonKey(includeIfNull: false)  int? departmentId,  int limit,  int offset, @JsonKey(includeIfNull: false)  String? productName, @JsonKey(includeIfNull: false)  int? productNumber, @JsonKey(includeIfNull: false)  String? departmentFrom, @JsonKey(includeIfNull: false)  String? authorFio, @JsonKey(includeIfNull: false)  Status? status, @JsonKey(includeIfNull: false)  SortBy? sortBy, @JsonKey(includeIfNull: false)  SortDir? sortDir, @JsonKey(includeIfNull: false)  int? dateFrom, @JsonKey(includeIfNull: false)  int? dateTo)?  $default,) {final _that = this;
switch (_that) {
case _GetQuestionsParams() when $default != null:
return $default(_that.userId,_that.departmentId,_that.limit,_that.offset,_that.productName,_that.productNumber,_that.departmentFrom,_that.authorFio,_that.status,_that.sortBy,_that.sortDir,_that.dateFrom,_that.dateTo);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _GetQuestionsParams implements GetQuestionsParams {
  const _GetQuestionsParams({@JsonKey(includeIfNull: false) this.userId, @JsonKey(includeIfNull: false) this.departmentId, this.limit = 5, this.offset = 0, @JsonKey(includeIfNull: false) this.productName, @JsonKey(includeIfNull: false) this.productNumber, @JsonKey(includeIfNull: false) this.departmentFrom, @JsonKey(includeIfNull: false) this.authorFio, @JsonKey(includeIfNull: false) this.status, @JsonKey(includeIfNull: false) this.sortBy, @JsonKey(includeIfNull: false) this.sortDir, @JsonKey(includeIfNull: false) this.dateFrom, @JsonKey(includeIfNull: false) this.dateTo});
  factory _GetQuestionsParams.fromJson(Map<String, dynamic> json) => _$GetQuestionsParamsFromJson(json);

@override@JsonKey(includeIfNull: false) final  int? userId;
@override@JsonKey(includeIfNull: false) final  int? departmentId;
@override@JsonKey() final  int limit;
//max 100
@override@JsonKey() final  int offset;
@override@JsonKey(includeIfNull: false) final  String? productName;
@override@JsonKey(includeIfNull: false) final  int? productNumber;
@override@JsonKey(includeIfNull: false) final  String? departmentFrom;
@override@JsonKey(includeIfNull: false) final  String? authorFio;
@override@JsonKey(includeIfNull: false) final  Status? status;
@override@JsonKey(includeIfNull: false) final  SortBy? sortBy;
@override@JsonKey(includeIfNull: false) final  SortDir? sortDir;
@override@JsonKey(includeIfNull: false) final  int? dateFrom;
@override@JsonKey(includeIfNull: false) final  int? dateTo;

/// Create a copy of GetQuestionsParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetQuestionsParamsCopyWith<_GetQuestionsParams> get copyWith => __$GetQuestionsParamsCopyWithImpl<_GetQuestionsParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetQuestionsParamsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetQuestionsParams&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.productName, productName) || other.productName == productName)&&(identical(other.productNumber, productNumber) || other.productNumber == productNumber)&&(identical(other.departmentFrom, departmentFrom) || other.departmentFrom == departmentFrom)&&(identical(other.authorFio, authorFio) || other.authorFio == authorFio)&&(identical(other.status, status) || other.status == status)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.sortDir, sortDir) || other.sortDir == sortDir)&&(identical(other.dateFrom, dateFrom) || other.dateFrom == dateFrom)&&(identical(other.dateTo, dateTo) || other.dateTo == dateTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,departmentId,limit,offset,productName,productNumber,departmentFrom,authorFio,status,sortBy,sortDir,dateFrom,dateTo);

@override
String toString() {
  return 'GetQuestionsParams(userId: $userId, departmentId: $departmentId, limit: $limit, offset: $offset, productName: $productName, productNumber: $productNumber, departmentFrom: $departmentFrom, authorFio: $authorFio, status: $status, sortBy: $sortBy, sortDir: $sortDir, dateFrom: $dateFrom, dateTo: $dateTo)';
}


}

/// @nodoc
abstract mixin class _$GetQuestionsParamsCopyWith<$Res> implements $GetQuestionsParamsCopyWith<$Res> {
  factory _$GetQuestionsParamsCopyWith(_GetQuestionsParams value, $Res Function(_GetQuestionsParams) _then) = __$GetQuestionsParamsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeIfNull: false) int? userId,@JsonKey(includeIfNull: false) int? departmentId, int limit, int offset,@JsonKey(includeIfNull: false) String? productName,@JsonKey(includeIfNull: false) int? productNumber,@JsonKey(includeIfNull: false) String? departmentFrom,@JsonKey(includeIfNull: false) String? authorFio,@JsonKey(includeIfNull: false) Status? status,@JsonKey(includeIfNull: false) SortBy? sortBy,@JsonKey(includeIfNull: false) SortDir? sortDir,@JsonKey(includeIfNull: false) int? dateFrom,@JsonKey(includeIfNull: false) int? dateTo
});




}
/// @nodoc
class __$GetQuestionsParamsCopyWithImpl<$Res>
    implements _$GetQuestionsParamsCopyWith<$Res> {
  __$GetQuestionsParamsCopyWithImpl(this._self, this._then);

  final _GetQuestionsParams _self;
  final $Res Function(_GetQuestionsParams) _then;

/// Create a copy of GetQuestionsParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = freezed,Object? departmentId = freezed,Object? limit = null,Object? offset = null,Object? productName = freezed,Object? productNumber = freezed,Object? departmentFrom = freezed,Object? authorFio = freezed,Object? status = freezed,Object? sortBy = freezed,Object? sortDir = freezed,Object? dateFrom = freezed,Object? dateTo = freezed,}) {
  return _then(_GetQuestionsParams(
userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int?,departmentId: freezed == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as int?,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,productName: freezed == productName ? _self.productName : productName // ignore: cast_nullable_to_non_nullable
as String?,productNumber: freezed == productNumber ? _self.productNumber : productNumber // ignore: cast_nullable_to_non_nullable
as int?,departmentFrom: freezed == departmentFrom ? _self.departmentFrom : departmentFrom // ignore: cast_nullable_to_non_nullable
as String?,authorFio: freezed == authorFio ? _self.authorFio : authorFio // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as Status?,sortBy: freezed == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as SortBy?,sortDir: freezed == sortDir ? _self.sortDir : sortDir // ignore: cast_nullable_to_non_nullable
as SortDir?,dateFrom: freezed == dateFrom ? _self.dateFrom : dateFrom // ignore: cast_nullable_to_non_nullable
as int?,dateTo: freezed == dateTo ? _self.dateTo : dateTo // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
