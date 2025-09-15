// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'drawing_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DrawingList {

 String get cwd; List<Breadcrumb> get breadcrumbs; int get total; int get page; int get perPage; List<Drawing> get items;
/// Create a copy of DrawingList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DrawingListCopyWith<DrawingList> get copyWith => _$DrawingListCopyWithImpl<DrawingList>(this as DrawingList, _$identity);

  /// Serializes this DrawingList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DrawingList&&(identical(other.cwd, cwd) || other.cwd == cwd)&&const DeepCollectionEquality().equals(other.breadcrumbs, breadcrumbs)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cwd,const DeepCollectionEquality().hash(breadcrumbs),total,page,perPage,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'DrawingList(cwd: $cwd, breadcrumbs: $breadcrumbs, total: $total, page: $page, perPage: $perPage, items: $items)';
}


}

/// @nodoc
abstract mixin class $DrawingListCopyWith<$Res>  {
  factory $DrawingListCopyWith(DrawingList value, $Res Function(DrawingList) _then) = _$DrawingListCopyWithImpl;
@useResult
$Res call({
 String cwd, List<Breadcrumb> breadcrumbs, int total, int page, int perPage, List<Drawing> items
});




}
/// @nodoc
class _$DrawingListCopyWithImpl<$Res>
    implements $DrawingListCopyWith<$Res> {
  _$DrawingListCopyWithImpl(this._self, this._then);

  final DrawingList _self;
  final $Res Function(DrawingList) _then;

/// Create a copy of DrawingList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cwd = null,Object? breadcrumbs = null,Object? total = null,Object? page = null,Object? perPage = null,Object? items = null,}) {
  return _then(_self.copyWith(
cwd: null == cwd ? _self.cwd : cwd // ignore: cast_nullable_to_non_nullable
as String,breadcrumbs: null == breadcrumbs ? _self.breadcrumbs : breadcrumbs // ignore: cast_nullable_to_non_nullable
as List<Breadcrumb>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Drawing>,
  ));
}

}


/// Adds pattern-matching-related methods to [DrawingList].
extension DrawingListPatterns on DrawingList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DrawingList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DrawingList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DrawingList value)  $default,){
final _that = this;
switch (_that) {
case _DrawingList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DrawingList value)?  $default,){
final _that = this;
switch (_that) {
case _DrawingList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String cwd,  List<Breadcrumb> breadcrumbs,  int total,  int page,  int perPage,  List<Drawing> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DrawingList() when $default != null:
return $default(_that.cwd,_that.breadcrumbs,_that.total,_that.page,_that.perPage,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String cwd,  List<Breadcrumb> breadcrumbs,  int total,  int page,  int perPage,  List<Drawing> items)  $default,) {final _that = this;
switch (_that) {
case _DrawingList():
return $default(_that.cwd,_that.breadcrumbs,_that.total,_that.page,_that.perPage,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String cwd,  List<Breadcrumb> breadcrumbs,  int total,  int page,  int perPage,  List<Drawing> items)?  $default,) {final _that = this;
switch (_that) {
case _DrawingList() when $default != null:
return $default(_that.cwd,_that.breadcrumbs,_that.total,_that.page,_that.perPage,_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _DrawingList implements DrawingList {
  const _DrawingList({required this.cwd, required final  List<Breadcrumb> breadcrumbs, required this.total, required this.page, required this.perPage, required final  List<Drawing> items}): _breadcrumbs = breadcrumbs,_items = items;
  factory _DrawingList.fromJson(Map<String, dynamic> json) => _$DrawingListFromJson(json);

@override final  String cwd;
 final  List<Breadcrumb> _breadcrumbs;
@override List<Breadcrumb> get breadcrumbs {
  if (_breadcrumbs is EqualUnmodifiableListView) return _breadcrumbs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_breadcrumbs);
}

@override final  int total;
@override final  int page;
@override final  int perPage;
 final  List<Drawing> _items;
@override List<Drawing> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of DrawingList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DrawingListCopyWith<_DrawingList> get copyWith => __$DrawingListCopyWithImpl<_DrawingList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DrawingListToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DrawingList&&(identical(other.cwd, cwd) || other.cwd == cwd)&&const DeepCollectionEquality().equals(other._breadcrumbs, _breadcrumbs)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cwd,const DeepCollectionEquality().hash(_breadcrumbs),total,page,perPage,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'DrawingList(cwd: $cwd, breadcrumbs: $breadcrumbs, total: $total, page: $page, perPage: $perPage, items: $items)';
}


}

/// @nodoc
abstract mixin class _$DrawingListCopyWith<$Res> implements $DrawingListCopyWith<$Res> {
  factory _$DrawingListCopyWith(_DrawingList value, $Res Function(_DrawingList) _then) = __$DrawingListCopyWithImpl;
@override @useResult
$Res call({
 String cwd, List<Breadcrumb> breadcrumbs, int total, int page, int perPage, List<Drawing> items
});




}
/// @nodoc
class __$DrawingListCopyWithImpl<$Res>
    implements _$DrawingListCopyWith<$Res> {
  __$DrawingListCopyWithImpl(this._self, this._then);

  final _DrawingList _self;
  final $Res Function(_DrawingList) _then;

/// Create a copy of DrawingList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cwd = null,Object? breadcrumbs = null,Object? total = null,Object? page = null,Object? perPage = null,Object? items = null,}) {
  return _then(_DrawingList(
cwd: null == cwd ? _self.cwd : cwd // ignore: cast_nullable_to_non_nullable
as String,breadcrumbs: null == breadcrumbs ? _self._breadcrumbs : breadcrumbs // ignore: cast_nullable_to_non_nullable
as List<Breadcrumb>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Drawing>,
  ));
}


}


/// @nodoc
mixin _$Breadcrumb {

 String get label; String get path;
/// Create a copy of Breadcrumb
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BreadcrumbCopyWith<Breadcrumb> get copyWith => _$BreadcrumbCopyWithImpl<Breadcrumb>(this as Breadcrumb, _$identity);

  /// Serializes this Breadcrumb to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Breadcrumb&&(identical(other.label, label) || other.label == label)&&(identical(other.path, path) || other.path == path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,path);

@override
String toString() {
  return 'Breadcrumb(label: $label, path: $path)';
}


}

/// @nodoc
abstract mixin class $BreadcrumbCopyWith<$Res>  {
  factory $BreadcrumbCopyWith(Breadcrumb value, $Res Function(Breadcrumb) _then) = _$BreadcrumbCopyWithImpl;
@useResult
$Res call({
 String label, String path
});




}
/// @nodoc
class _$BreadcrumbCopyWithImpl<$Res>
    implements $BreadcrumbCopyWith<$Res> {
  _$BreadcrumbCopyWithImpl(this._self, this._then);

  final Breadcrumb _self;
  final $Res Function(Breadcrumb) _then;

/// Create a copy of Breadcrumb
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? path = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Breadcrumb].
extension BreadcrumbPatterns on Breadcrumb {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Breadcrumb value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Breadcrumb() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Breadcrumb value)  $default,){
final _that = this;
switch (_that) {
case _Breadcrumb():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Breadcrumb value)?  $default,){
final _that = this;
switch (_that) {
case _Breadcrumb() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String path)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Breadcrumb() when $default != null:
return $default(_that.label,_that.path);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String path)  $default,) {final _that = this;
switch (_that) {
case _Breadcrumb():
return $default(_that.label,_that.path);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String path)?  $default,) {final _that = this;
switch (_that) {
case _Breadcrumb() when $default != null:
return $default(_that.label,_that.path);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Breadcrumb implements Breadcrumb {
  const _Breadcrumb({required this.label, required this.path});
  factory _Breadcrumb.fromJson(Map<String, dynamic> json) => _$BreadcrumbFromJson(json);

@override final  String label;
@override final  String path;

/// Create a copy of Breadcrumb
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BreadcrumbCopyWith<_Breadcrumb> get copyWith => __$BreadcrumbCopyWithImpl<_Breadcrumb>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BreadcrumbToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Breadcrumb&&(identical(other.label, label) || other.label == label)&&(identical(other.path, path) || other.path == path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,path);

@override
String toString() {
  return 'Breadcrumb(label: $label, path: $path)';
}


}

/// @nodoc
abstract mixin class _$BreadcrumbCopyWith<$Res> implements $BreadcrumbCopyWith<$Res> {
  factory _$BreadcrumbCopyWith(_Breadcrumb value, $Res Function(_Breadcrumb) _then) = __$BreadcrumbCopyWithImpl;
@override @useResult
$Res call({
 String label, String path
});




}
/// @nodoc
class __$BreadcrumbCopyWithImpl<$Res>
    implements _$BreadcrumbCopyWith<$Res> {
  __$BreadcrumbCopyWithImpl(this._self, this._then);

  final _Breadcrumb _self;
  final $Res Function(_Breadcrumb) _then;

/// Create a copy of Breadcrumb
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? path = null,}) {
  return _then(_Breadcrumb(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
