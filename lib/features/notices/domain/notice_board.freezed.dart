// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_board.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PendingSave {

 Set<String> get ids; bool get isRead;
/// Create a copy of PendingSave
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingSaveCopyWith<PendingSave> get copyWith => _$PendingSaveCopyWithImpl<PendingSave>(this as PendingSave, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PendingSave;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingSave&&const DeepCollectionEquality().equals(other.ids, _this.ids)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead));
}


@override
int get hashCode {
  final _this = this as PendingSave;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.ids),_this.isRead);
}

@override
String toString() {
  final _this = this as PendingSave;
  return 'PendingSave(ids: ${_this.ids}, isRead: ${_this.isRead})';
}


}

/// @nodoc
abstract mixin class $PendingSaveCopyWith<$Res>  {
  factory $PendingSaveCopyWith(PendingSave value, $Res Function(PendingSave) _then) = _$PendingSaveCopyWithImpl;
@useResult
$Res call({
 Set<String> ids, bool isRead
});




}
/// @nodoc
class _$PendingSaveCopyWithImpl<$Res>
    implements $PendingSaveCopyWith<$Res> {
  _$PendingSaveCopyWithImpl(this._self, this._then);

  final PendingSave _self;
  final $Res Function(PendingSave) _then;

/// Create a copy of PendingSave
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ids = null,Object? isRead = null,}) {
  return _then(PendingSave(
ids: null == ids ? _self.ids : ids // ignore: cast_nullable_to_non_nullable
as Set<String>,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingSave].
extension PendingSavePatterns on PendingSave {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingSave value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingSave() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingSave value)  $default,){
final _that = this;
switch (_that) {
case _PendingSave():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingSave value)?  $default,){
final _that = this;
switch (_that) {
case _PendingSave() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Set<String> ids,  bool isRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingSave() when $default != null:
return $default(_that.ids,_that.isRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Set<String> ids,  bool isRead)  $default,) {final _that = this;
switch (_that) {
case _PendingSave():
return $default(_that.ids,_that.isRead);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Set<String> ids,  bool isRead)?  $default,) {final _that = this;
switch (_that) {
case _PendingSave() when $default != null:
return $default(_that.ids,_that.isRead);case _:
  return null;

}
}

}

/// @nodoc


class _PendingSave implements PendingSave {
  const _PendingSave({required  Set<String> ids, required this.isRead}): _ids = ids;
  

 final  Set<String> _ids;
@override Set<String> get ids {
  if (_ids is EqualUnmodifiableSetView) return _ids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_ids);
}

@override final  bool isRead;

/// Create a copy of PendingSave
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingSaveCopyWith<_PendingSave> get copyWith => __$PendingSaveCopyWithImpl<_PendingSave>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingSave&&const DeepCollectionEquality().equals(other.ids, _ids)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_ids),isRead);
}

@override
String toString() {
    return 'PendingSave(ids: $ids, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class _$PendingSaveCopyWith<$Res> implements $PendingSaveCopyWith<$Res> {
  factory _$PendingSaveCopyWith(_PendingSave value, $Res Function(_PendingSave) _then) = __$PendingSaveCopyWithImpl;
@override @useResult
$Res call({
 Set<String> ids, bool isRead
});




}
/// @nodoc
class __$PendingSaveCopyWithImpl<$Res>
    implements _$PendingSaveCopyWith<$Res> {
  __$PendingSaveCopyWithImpl(this._self, this._then);

  final _PendingSave _self;
  final $Res Function(_PendingSave) _then;

/// Create a copy of PendingSave
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ids = null,Object? isRead = null,}) {
  return _then(_PendingSave(
ids: null == ids ? _self._ids : ids // ignore: cast_nullable_to_non_nullable
as Set<String>,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NoticeBoard {

 NoticeFeed get confirmed; List<PendingSave> get pending;
/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeBoardCopyWith<NoticeBoard> get copyWith => _$NoticeBoardCopyWithImpl<NoticeBoard>(this as NoticeBoard, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeBoard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeBoard&&(identical(other.confirmed, _this.confirmed) || other.confirmed == _this.confirmed)&&const DeepCollectionEquality().equals(other.pending, _this.pending));
}


@override
int get hashCode {
  final _this = this as NoticeBoard;
  return Object.hash(runtimeType,_this.confirmed,const DeepCollectionEquality().hash(_this.pending));
}

@override
String toString() {
  final _this = this as NoticeBoard;
  return 'NoticeBoard(confirmed: ${_this.confirmed}, pending: ${_this.pending})';
}


}

/// @nodoc
abstract mixin class $NoticeBoardCopyWith<$Res>  {
  factory $NoticeBoardCopyWith(NoticeBoard value, $Res Function(NoticeBoard) _then) = _$NoticeBoardCopyWithImpl;
@useResult
$Res call({
 NoticeFeed confirmed, List<PendingSave> pending
});


$NoticeFeedCopyWith<$Res> get confirmed;

}
/// @nodoc
class _$NoticeBoardCopyWithImpl<$Res>
    implements $NoticeBoardCopyWith<$Res> {
  _$NoticeBoardCopyWithImpl(this._self, this._then);

  final NoticeBoard _self;
  final $Res Function(NoticeBoard) _then;

/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? confirmed = null,Object? pending = null,}) {
  return _then(NoticeBoard(
confirmed: null == confirmed ? _self.confirmed : confirmed // ignore: cast_nullable_to_non_nullable
as NoticeFeed,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as List<PendingSave>,
  ));
}
/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedCopyWith<$Res> get confirmed {
  
  return $NoticeFeedCopyWith<$Res>(_self.confirmed, (value) {
    return _then(_self.copyWith(confirmed: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticeBoard].
extension NoticeBoardPatterns on NoticeBoard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeBoard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeBoard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeBoard value)  $default,){
final _that = this;
switch (_that) {
case _NoticeBoard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeBoard value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeBoard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NoticeFeed confirmed,  List<PendingSave> pending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeBoard() when $default != null:
return $default(_that.confirmed,_that.pending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NoticeFeed confirmed,  List<PendingSave> pending)  $default,) {final _that = this;
switch (_that) {
case _NoticeBoard():
return $default(_that.confirmed,_that.pending);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NoticeFeed confirmed,  List<PendingSave> pending)?  $default,) {final _that = this;
switch (_that) {
case _NoticeBoard() when $default != null:
return $default(_that.confirmed,_that.pending);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeBoard extends NoticeBoard {
  const _NoticeBoard({required this.confirmed,  List<PendingSave> pending = const <PendingSave>[]}): _pending = pending,super._();
  

@override final  NoticeFeed confirmed;
 final  List<PendingSave> _pending;
@override@JsonKey() List<PendingSave> get pending {
  if (_pending is EqualUnmodifiableListView) return _pending;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pending);
}


/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeBoardCopyWith<_NoticeBoard> get copyWith => __$NoticeBoardCopyWithImpl<_NoticeBoard>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeBoard&&(identical(other.confirmed, confirmed) || other.confirmed == confirmed)&&const DeepCollectionEquality().equals(other.pending, _pending));
}


@override
int get hashCode {
    return Object.hash(runtimeType,confirmed,const DeepCollectionEquality().hash(_pending));
}

@override
String toString() {
    return 'NoticeBoard(confirmed: $confirmed, pending: $pending)';
}


}

/// @nodoc
abstract mixin class _$NoticeBoardCopyWith<$Res> implements $NoticeBoardCopyWith<$Res> {
  factory _$NoticeBoardCopyWith(_NoticeBoard value, $Res Function(_NoticeBoard) _then) = __$NoticeBoardCopyWithImpl;
@override @useResult
$Res call({
 NoticeFeed confirmed, List<PendingSave> pending
});


@override $NoticeFeedCopyWith<$Res> get confirmed;

}
/// @nodoc
class __$NoticeBoardCopyWithImpl<$Res>
    implements _$NoticeBoardCopyWith<$Res> {
  __$NoticeBoardCopyWithImpl(this._self, this._then);

  final _NoticeBoard _self;
  final $Res Function(_NoticeBoard) _then;

/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? confirmed = null,Object? pending = null,}) {
  return _then(_NoticeBoard(
confirmed: null == confirmed ? _self.confirmed : confirmed // ignore: cast_nullable_to_non_nullable
as NoticeFeed,pending: null == pending ? _self._pending : pending // ignore: cast_nullable_to_non_nullable
as List<PendingSave>,
  ));
}

/// Create a copy of NoticeBoard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedCopyWith<$Res> get confirmed {
  
  return $NoticeFeedCopyWith<$Res>(_self.confirmed, (value) {
    return _then(_self.copyWith(confirmed: value));
  });
}
}

// dart format on
