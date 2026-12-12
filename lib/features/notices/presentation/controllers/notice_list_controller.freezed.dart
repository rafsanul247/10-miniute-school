// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_list_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeListView {

 NoticeFilter get filter; String? get openId;
/// Create a copy of NoticeListView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeListViewCopyWith<NoticeListView> get copyWith => _$NoticeListViewCopyWithImpl<NoticeListView>(this as NoticeListView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeListView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeListView&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.openId, _this.openId) || other.openId == _this.openId));
}


@override
int get hashCode {
  final _this = this as NoticeListView;
  return Object.hash(runtimeType,_this.filter,_this.openId);
}

@override
String toString() {
  final _this = this as NoticeListView;
  return 'NoticeListView(filter: ${_this.filter}, openId: ${_this.openId})';
}


}

/// @nodoc
abstract mixin class $NoticeListViewCopyWith<$Res>  {
  factory $NoticeListViewCopyWith(NoticeListView value, $Res Function(NoticeListView) _then) = _$NoticeListViewCopyWithImpl;
@useResult
$Res call({
 NoticeFilter filter, String? openId
});




}
/// @nodoc
class _$NoticeListViewCopyWithImpl<$Res>
    implements $NoticeListViewCopyWith<$Res> {
  _$NoticeListViewCopyWithImpl(this._self, this._then);

  final NoticeListView _self;
  final $Res Function(NoticeListView) _then;

/// Create a copy of NoticeListView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = null,Object? openId = freezed,}) {
  return _then(NoticeListView(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,openId: freezed == openId ? _self.openId : openId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeListView].
extension NoticeListViewPatterns on NoticeListView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeListView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeListView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeListView value)  $default,){
final _that = this;
switch (_that) {
case _NoticeListView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeListView value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeListView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NoticeFilter filter,  String? openId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeListView() when $default != null:
return $default(_that.filter,_that.openId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NoticeFilter filter,  String? openId)  $default,) {final _that = this;
switch (_that) {
case _NoticeListView():
return $default(_that.filter,_that.openId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NoticeFilter filter,  String? openId)?  $default,) {final _that = this;
switch (_that) {
case _NoticeListView() when $default != null:
return $default(_that.filter,_that.openId);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeListView extends NoticeListView {
  const _NoticeListView({this.filter = NoticeFilter.all, this.openId}): super._();
  

@override@JsonKey() final  NoticeFilter filter;
@override final  String? openId;

/// Create a copy of NoticeListView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeListViewCopyWith<_NoticeListView> get copyWith => __$NoticeListViewCopyWithImpl<_NoticeListView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeListView&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.openId, openId) || other.openId == openId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter,openId);
}

@override
String toString() {
    return 'NoticeListView(filter: $filter, openId: $openId)';
}


}

/// @nodoc
abstract mixin class _$NoticeListViewCopyWith<$Res> implements $NoticeListViewCopyWith<$Res> {
  factory _$NoticeListViewCopyWith(_NoticeListView value, $Res Function(_NoticeListView) _then) = __$NoticeListViewCopyWithImpl;
@override @useResult
$Res call({
 NoticeFilter filter, String? openId
});




}
/// @nodoc
class __$NoticeListViewCopyWithImpl<$Res>
    implements _$NoticeListViewCopyWith<$Res> {
  __$NoticeListViewCopyWithImpl(this._self, this._then);

  final _NoticeListView _self;
  final $Res Function(_NoticeListView) _then;

/// Create a copy of NoticeListView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = null,Object? openId = freezed,}) {
  return _then(_NoticeListView(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,openId: freezed == openId ? _self.openId : openId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
