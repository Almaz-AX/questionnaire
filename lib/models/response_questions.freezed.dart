// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'response_questions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ResponseQuestions {

 int get totalRows; List<Question> get items;
/// Create a copy of ResponseQuestions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResponseQuestionsCopyWith<ResponseQuestions> get copyWith => _$ResponseQuestionsCopyWithImpl<ResponseQuestions>(this as ResponseQuestions, _$identity);

  /// Serializes this ResponseQuestions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResponseQuestions&&(identical(other.totalRows, totalRows) || other.totalRows == totalRows)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalRows,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'ResponseQuestions(totalRows: $totalRows, items: $items)';
}


}

/// @nodoc
abstract mixin class $ResponseQuestionsCopyWith<$Res>  {
  factory $ResponseQuestionsCopyWith(ResponseQuestions value, $Res Function(ResponseQuestions) _then) = _$ResponseQuestionsCopyWithImpl;
@useResult
$Res call({
 int totalRows, List<Question> items
});




}
/// @nodoc
class _$ResponseQuestionsCopyWithImpl<$Res>
    implements $ResponseQuestionsCopyWith<$Res> {
  _$ResponseQuestionsCopyWithImpl(this._self, this._then);

  final ResponseQuestions _self;
  final $Res Function(ResponseQuestions) _then;

/// Create a copy of ResponseQuestions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalRows = null,Object? items = null,}) {
  return _then(_self.copyWith(
totalRows: null == totalRows ? _self.totalRows : totalRows // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Question>,
  ));
}

}


/// Adds pattern-matching-related methods to [ResponseQuestions].
extension ResponseQuestionsPatterns on ResponseQuestions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResponseQuestions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResponseQuestions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResponseQuestions value)  $default,){
final _that = this;
switch (_that) {
case _ResponseQuestions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResponseQuestions value)?  $default,){
final _that = this;
switch (_that) {
case _ResponseQuestions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalRows,  List<Question> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResponseQuestions() when $default != null:
return $default(_that.totalRows,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalRows,  List<Question> items)  $default,) {final _that = this;
switch (_that) {
case _ResponseQuestions():
return $default(_that.totalRows,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalRows,  List<Question> items)?  $default,) {final _that = this;
switch (_that) {
case _ResponseQuestions() when $default != null:
return $default(_that.totalRows,_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _ResponseQuestions implements ResponseQuestions {
  const _ResponseQuestions({required this.totalRows, required final  List<Question> items}): _items = items;
  factory _ResponseQuestions.fromJson(Map<String, dynamic> json) => _$ResponseQuestionsFromJson(json);

@override final  int totalRows;
 final  List<Question> _items;
@override List<Question> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ResponseQuestions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResponseQuestionsCopyWith<_ResponseQuestions> get copyWith => __$ResponseQuestionsCopyWithImpl<_ResponseQuestions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResponseQuestionsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResponseQuestions&&(identical(other.totalRows, totalRows) || other.totalRows == totalRows)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalRows,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'ResponseQuestions(totalRows: $totalRows, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ResponseQuestionsCopyWith<$Res> implements $ResponseQuestionsCopyWith<$Res> {
  factory _$ResponseQuestionsCopyWith(_ResponseQuestions value, $Res Function(_ResponseQuestions) _then) = __$ResponseQuestionsCopyWithImpl;
@override @useResult
$Res call({
 int totalRows, List<Question> items
});




}
/// @nodoc
class __$ResponseQuestionsCopyWithImpl<$Res>
    implements _$ResponseQuestionsCopyWith<$Res> {
  __$ResponseQuestionsCopyWithImpl(this._self, this._then);

  final _ResponseQuestions _self;
  final $Res Function(_ResponseQuestions) _then;

/// Create a copy of ResponseQuestions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalRows = null,Object? items = null,}) {
  return _then(_ResponseQuestions(
totalRows: null == totalRows ? _self.totalRows : totalRows // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Question>,
  ));
}


}

// dart format on
