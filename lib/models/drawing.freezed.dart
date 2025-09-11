// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'drawing.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Drawing {

 String get name; bool get isDir; int get size; int get mtime; String get mtimeH; String get ext; String get path; String? get viewUrl; String? get downloadUrl;
/// Create a copy of Drawing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DrawingCopyWith<Drawing> get copyWith => _$DrawingCopyWithImpl<Drawing>(this as Drawing, _$identity);

  /// Serializes this Drawing to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Drawing&&(identical(other.name, name) || other.name == name)&&(identical(other.isDir, isDir) || other.isDir == isDir)&&(identical(other.size, size) || other.size == size)&&(identical(other.mtime, mtime) || other.mtime == mtime)&&(identical(other.mtimeH, mtimeH) || other.mtimeH == mtimeH)&&(identical(other.ext, ext) || other.ext == ext)&&(identical(other.path, path) || other.path == path)&&(identical(other.viewUrl, viewUrl) || other.viewUrl == viewUrl)&&(identical(other.downloadUrl, downloadUrl) || other.downloadUrl == downloadUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,isDir,size,mtime,mtimeH,ext,path,viewUrl,downloadUrl);

@override
String toString() {
  return 'Drawing(name: $name, isDir: $isDir, size: $size, mtime: $mtime, mtimeH: $mtimeH, ext: $ext, path: $path, viewUrl: $viewUrl, downloadUrl: $downloadUrl)';
}


}

/// @nodoc
abstract mixin class $DrawingCopyWith<$Res>  {
  factory $DrawingCopyWith(Drawing value, $Res Function(Drawing) _then) = _$DrawingCopyWithImpl;
@useResult
$Res call({
 String name, bool isDir, int size, int mtime, String mtimeH, String ext, String path, String? viewUrl, String? downloadUrl
});




}
/// @nodoc
class _$DrawingCopyWithImpl<$Res>
    implements $DrawingCopyWith<$Res> {
  _$DrawingCopyWithImpl(this._self, this._then);

  final Drawing _self;
  final $Res Function(Drawing) _then;

/// Create a copy of Drawing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? isDir = null,Object? size = null,Object? mtime = null,Object? mtimeH = null,Object? ext = null,Object? path = null,Object? viewUrl = freezed,Object? downloadUrl = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isDir: null == isDir ? _self.isDir : isDir // ignore: cast_nullable_to_non_nullable
as bool,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,mtime: null == mtime ? _self.mtime : mtime // ignore: cast_nullable_to_non_nullable
as int,mtimeH: null == mtimeH ? _self.mtimeH : mtimeH // ignore: cast_nullable_to_non_nullable
as String,ext: null == ext ? _self.ext : ext // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,viewUrl: freezed == viewUrl ? _self.viewUrl : viewUrl // ignore: cast_nullable_to_non_nullable
as String?,downloadUrl: freezed == downloadUrl ? _self.downloadUrl : downloadUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Drawing].
extension DrawingPatterns on Drawing {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Drawing value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Drawing() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Drawing value)  $default,){
final _that = this;
switch (_that) {
case _Drawing():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Drawing value)?  $default,){
final _that = this;
switch (_that) {
case _Drawing() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  bool isDir,  int size,  int mtime,  String mtimeH,  String ext,  String path,  String? viewUrl,  String? downloadUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Drawing() when $default != null:
return $default(_that.name,_that.isDir,_that.size,_that.mtime,_that.mtimeH,_that.ext,_that.path,_that.viewUrl,_that.downloadUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  bool isDir,  int size,  int mtime,  String mtimeH,  String ext,  String path,  String? viewUrl,  String? downloadUrl)  $default,) {final _that = this;
switch (_that) {
case _Drawing():
return $default(_that.name,_that.isDir,_that.size,_that.mtime,_that.mtimeH,_that.ext,_that.path,_that.viewUrl,_that.downloadUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  bool isDir,  int size,  int mtime,  String mtimeH,  String ext,  String path,  String? viewUrl,  String? downloadUrl)?  $default,) {final _that = this;
switch (_that) {
case _Drawing() when $default != null:
return $default(_that.name,_that.isDir,_that.size,_that.mtime,_that.mtimeH,_that.ext,_that.path,_that.viewUrl,_that.downloadUrl);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _Drawing implements Drawing {
  const _Drawing({required this.name, required this.isDir, required this.size, required this.mtime, required this.mtimeH, required this.ext, required this.path, this.viewUrl, this.downloadUrl});
  factory _Drawing.fromJson(Map<String, dynamic> json) => _$DrawingFromJson(json);

@override final  String name;
@override final  bool isDir;
@override final  int size;
@override final  int mtime;
@override final  String mtimeH;
@override final  String ext;
@override final  String path;
@override final  String? viewUrl;
@override final  String? downloadUrl;

/// Create a copy of Drawing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DrawingCopyWith<_Drawing> get copyWith => __$DrawingCopyWithImpl<_Drawing>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DrawingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Drawing&&(identical(other.name, name) || other.name == name)&&(identical(other.isDir, isDir) || other.isDir == isDir)&&(identical(other.size, size) || other.size == size)&&(identical(other.mtime, mtime) || other.mtime == mtime)&&(identical(other.mtimeH, mtimeH) || other.mtimeH == mtimeH)&&(identical(other.ext, ext) || other.ext == ext)&&(identical(other.path, path) || other.path == path)&&(identical(other.viewUrl, viewUrl) || other.viewUrl == viewUrl)&&(identical(other.downloadUrl, downloadUrl) || other.downloadUrl == downloadUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,isDir,size,mtime,mtimeH,ext,path,viewUrl,downloadUrl);

@override
String toString() {
  return 'Drawing(name: $name, isDir: $isDir, size: $size, mtime: $mtime, mtimeH: $mtimeH, ext: $ext, path: $path, viewUrl: $viewUrl, downloadUrl: $downloadUrl)';
}


}

/// @nodoc
abstract mixin class _$DrawingCopyWith<$Res> implements $DrawingCopyWith<$Res> {
  factory _$DrawingCopyWith(_Drawing value, $Res Function(_Drawing) _then) = __$DrawingCopyWithImpl;
@override @useResult
$Res call({
 String name, bool isDir, int size, int mtime, String mtimeH, String ext, String path, String? viewUrl, String? downloadUrl
});




}
/// @nodoc
class __$DrawingCopyWithImpl<$Res>
    implements _$DrawingCopyWith<$Res> {
  __$DrawingCopyWithImpl(this._self, this._then);

  final _Drawing _self;
  final $Res Function(_Drawing) _then;

/// Create a copy of Drawing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? isDir = null,Object? size = null,Object? mtime = null,Object? mtimeH = null,Object? ext = null,Object? path = null,Object? viewUrl = freezed,Object? downloadUrl = freezed,}) {
  return _then(_Drawing(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isDir: null == isDir ? _self.isDir : isDir // ignore: cast_nullable_to_non_nullable
as bool,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,mtime: null == mtime ? _self.mtime : mtime // ignore: cast_nullable_to_non_nullable
as int,mtimeH: null == mtimeH ? _self.mtimeH : mtimeH // ignore: cast_nullable_to_non_nullable
as String,ext: null == ext ? _self.ext : ext // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,viewUrl: freezed == viewUrl ? _self.viewUrl : viewUrl // ignore: cast_nullable_to_non_nullable
as String?,downloadUrl: freezed == downloadUrl ? _self.downloadUrl : downloadUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
