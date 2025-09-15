// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'drawing_list_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DrawingListParams {

@JsonKey(includeIfNull: false) String? get path;@JsonKey(includeIfNull: false) String? get q;@JsonKey(includeIfNull: false) SortBy? get sortBy;@JsonKey(includeIfNull: false) SortDir? get sortDir;@JsonKey(includeIfNull: false) Only? get only; int get page;//max 1000
 int get perPage;
/// Create a copy of DrawingListParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DrawingListParamsCopyWith<DrawingListParams> get copyWith => _$DrawingListParamsCopyWithImpl<DrawingListParams>(this as DrawingListParams, _$identity);

  /// Serializes this DrawingListParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DrawingListParams&&(identical(other.path, path) || other.path == path)&&(identical(other.q, q) || other.q == q)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.sortDir, sortDir) || other.sortDir == sortDir)&&(identical(other.only, only) || other.only == only)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,path,q,sortBy,sortDir,only,page,perPage);

@override
String toString() {
  return 'DrawingListParams(path: $path, q: $q, sortBy: $sortBy, sortDir: $sortDir, only: $only, page: $page, perPage: $perPage)';
}


}

/// @nodoc
abstract mixin class $DrawingListParamsCopyWith<$Res>  {
  factory $DrawingListParamsCopyWith(DrawingListParams value, $Res Function(DrawingListParams) _then) = _$DrawingListParamsCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeIfNull: false) String? path,@JsonKey(includeIfNull: false) String? q,@JsonKey(includeIfNull: false) SortBy? sortBy,@JsonKey(includeIfNull: false) SortDir? sortDir,@JsonKey(includeIfNull: false) Only? only, int page, int perPage
});




}
/// @nodoc
class _$DrawingListParamsCopyWithImpl<$Res>
    implements $DrawingListParamsCopyWith<$Res> {
  _$DrawingListParamsCopyWithImpl(this._self, this._then);

  final DrawingListParams _self;
  final $Res Function(DrawingListParams) _then;

/// Create a copy of DrawingListParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = freezed,Object? q = freezed,Object? sortBy = freezed,Object? sortDir = freezed,Object? only = freezed,Object? page = null,Object? perPage = null,}) {
  return _then(_self.copyWith(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,q: freezed == q ? _self.q : q // ignore: cast_nullable_to_non_nullable
as String?,sortBy: freezed == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as SortBy?,sortDir: freezed == sortDir ? _self.sortDir : sortDir // ignore: cast_nullable_to_non_nullable
as SortDir?,only: freezed == only ? _self.only : only // ignore: cast_nullable_to_non_nullable
as Only?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DrawingListParams].
extension DrawingListParamsPatterns on DrawingListParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DrawingListParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DrawingListParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DrawingListParams value)  $default,){
final _that = this;
switch (_that) {
case _DrawingListParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DrawingListParams value)?  $default,){
final _that = this;
switch (_that) {
case _DrawingListParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? path, @JsonKey(includeIfNull: false)  String? q, @JsonKey(includeIfNull: false)  SortBy? sortBy, @JsonKey(includeIfNull: false)  SortDir? sortDir, @JsonKey(includeIfNull: false)  Only? only,  int page,  int perPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DrawingListParams() when $default != null:
return $default(_that.path,_that.q,_that.sortBy,_that.sortDir,_that.only,_that.page,_that.perPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeIfNull: false)  String? path, @JsonKey(includeIfNull: false)  String? q, @JsonKey(includeIfNull: false)  SortBy? sortBy, @JsonKey(includeIfNull: false)  SortDir? sortDir, @JsonKey(includeIfNull: false)  Only? only,  int page,  int perPage)  $default,) {final _that = this;
switch (_that) {
case _DrawingListParams():
return $default(_that.path,_that.q,_that.sortBy,_that.sortDir,_that.only,_that.page,_that.perPage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeIfNull: false)  String? path, @JsonKey(includeIfNull: false)  String? q, @JsonKey(includeIfNull: false)  SortBy? sortBy, @JsonKey(includeIfNull: false)  SortDir? sortDir, @JsonKey(includeIfNull: false)  Only? only,  int page,  int perPage)?  $default,) {final _that = this;
switch (_that) {
case _DrawingListParams() when $default != null:
return $default(_that.path,_that.q,_that.sortBy,_that.sortDir,_that.only,_that.page,_that.perPage);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _DrawingListParams implements DrawingListParams {
  const _DrawingListParams({@JsonKey(includeIfNull: false) this.path, @JsonKey(includeIfNull: false) this.q, @JsonKey(includeIfNull: false) this.sortBy, @JsonKey(includeIfNull: false) this.sortDir, @JsonKey(includeIfNull: false) this.only, this.page = 1, this.perPage = 100});
  factory _DrawingListParams.fromJson(Map<String, dynamic> json) => _$DrawingListParamsFromJson(json);

@override@JsonKey(includeIfNull: false) final  String? path;
@override@JsonKey(includeIfNull: false) final  String? q;
@override@JsonKey(includeIfNull: false) final  SortBy? sortBy;
@override@JsonKey(includeIfNull: false) final  SortDir? sortDir;
@override@JsonKey(includeIfNull: false) final  Only? only;
@override@JsonKey() final  int page;
//max 1000
@override@JsonKey() final  int perPage;

/// Create a copy of DrawingListParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DrawingListParamsCopyWith<_DrawingListParams> get copyWith => __$DrawingListParamsCopyWithImpl<_DrawingListParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DrawingListParamsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DrawingListParams&&(identical(other.path, path) || other.path == path)&&(identical(other.q, q) || other.q == q)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy)&&(identical(other.sortDir, sortDir) || other.sortDir == sortDir)&&(identical(other.only, only) || other.only == only)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,path,q,sortBy,sortDir,only,page,perPage);

@override
String toString() {
  return 'DrawingListParams(path: $path, q: $q, sortBy: $sortBy, sortDir: $sortDir, only: $only, page: $page, perPage: $perPage)';
}


}

/// @nodoc
abstract mixin class _$DrawingListParamsCopyWith<$Res> implements $DrawingListParamsCopyWith<$Res> {
  factory _$DrawingListParamsCopyWith(_DrawingListParams value, $Res Function(_DrawingListParams) _then) = __$DrawingListParamsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeIfNull: false) String? path,@JsonKey(includeIfNull: false) String? q,@JsonKey(includeIfNull: false) SortBy? sortBy,@JsonKey(includeIfNull: false) SortDir? sortDir,@JsonKey(includeIfNull: false) Only? only, int page, int perPage
});




}
/// @nodoc
class __$DrawingListParamsCopyWithImpl<$Res>
    implements _$DrawingListParamsCopyWith<$Res> {
  __$DrawingListParamsCopyWithImpl(this._self, this._then);

  final _DrawingListParams _self;
  final $Res Function(_DrawingListParams) _then;

/// Create a copy of DrawingListParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = freezed,Object? q = freezed,Object? sortBy = freezed,Object? sortDir = freezed,Object? only = freezed,Object? page = null,Object? perPage = null,}) {
  return _then(_DrawingListParams(
path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,q: freezed == q ? _self.q : q // ignore: cast_nullable_to_non_nullable
as String?,sortBy: freezed == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as SortBy?,sortDir: freezed == sortDir ? _self.sortDir : sortDir // ignore: cast_nullable_to_non_nullable
as SortDir?,only: freezed == only ? _self.only : only // ignore: cast_nullable_to_non_nullable
as Only?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
