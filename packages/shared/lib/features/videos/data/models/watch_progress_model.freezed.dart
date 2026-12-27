// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'watch_progress_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WatchProgressModel {

 String get lessonId; int get lastPosition; int get watchedSeconds; bool get completed; int get viewCount;@JsonKey(fromJson: dateTimeFromJson) DateTime get updatedAt;
/// Create a copy of WatchProgressModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchProgressModelCopyWith<WatchProgressModel> get copyWith => _$WatchProgressModelCopyWithImpl<WatchProgressModel>(this as WatchProgressModel, _$identity);

  /// Serializes this WatchProgressModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchProgressModel&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.lastPosition, lastPosition) || other.lastPosition == lastPosition)&&(identical(other.watchedSeconds, watchedSeconds) || other.watchedSeconds == watchedSeconds)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.viewCount, viewCount) || other.viewCount == viewCount)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,lastPosition,watchedSeconds,completed,viewCount,updatedAt);

@override
String toString() {
  return 'WatchProgressModel(lessonId: $lessonId, lastPosition: $lastPosition, watchedSeconds: $watchedSeconds, completed: $completed, viewCount: $viewCount, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $WatchProgressModelCopyWith<$Res>  {
  factory $WatchProgressModelCopyWith(WatchProgressModel value, $Res Function(WatchProgressModel) _then) = _$WatchProgressModelCopyWithImpl;
@useResult
$Res call({
 String lessonId, int lastPosition, int watchedSeconds, bool completed, int viewCount,@JsonKey(fromJson: dateTimeFromJson) DateTime updatedAt
});




}
/// @nodoc
class _$WatchProgressModelCopyWithImpl<$Res>
    implements $WatchProgressModelCopyWith<$Res> {
  _$WatchProgressModelCopyWithImpl(this._self, this._then);

  final WatchProgressModel _self;
  final $Res Function(WatchProgressModel) _then;

/// Create a copy of WatchProgressModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lessonId = null,Object? lastPosition = null,Object? watchedSeconds = null,Object? completed = null,Object? viewCount = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,lastPosition: null == lastPosition ? _self.lastPosition : lastPosition // ignore: cast_nullable_to_non_nullable
as int,watchedSeconds: null == watchedSeconds ? _self.watchedSeconds : watchedSeconds // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,viewCount: null == viewCount ? _self.viewCount : viewCount // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WatchProgressModel].
extension WatchProgressModelPatterns on WatchProgressModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WatchProgressModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchProgressModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WatchProgressModel value)  $default,){
final _that = this;
switch (_that) {
case _WatchProgressModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WatchProgressModel value)?  $default,){
final _that = this;
switch (_that) {
case _WatchProgressModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lessonId,  int lastPosition,  int watchedSeconds,  bool completed,  int viewCount, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchProgressModel() when $default != null:
return $default(_that.lessonId,_that.lastPosition,_that.watchedSeconds,_that.completed,_that.viewCount,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lessonId,  int lastPosition,  int watchedSeconds,  bool completed,  int viewCount, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _WatchProgressModel():
return $default(_that.lessonId,_that.lastPosition,_that.watchedSeconds,_that.completed,_that.viewCount,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lessonId,  int lastPosition,  int watchedSeconds,  bool completed,  int viewCount, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _WatchProgressModel() when $default != null:
return $default(_that.lessonId,_that.lastPosition,_that.watchedSeconds,_that.completed,_that.viewCount,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WatchProgressModel extends WatchProgressModel {
  const _WatchProgressModel({required this.lessonId, this.lastPosition = 0, this.watchedSeconds = 0, this.completed = false, this.viewCount = 0, @JsonKey(fromJson: dateTimeFromJson) required this.updatedAt}): super._();
  factory _WatchProgressModel.fromJson(Map<String, dynamic> json) => _$WatchProgressModelFromJson(json);

@override final  String lessonId;
@override@JsonKey() final  int lastPosition;
@override@JsonKey() final  int watchedSeconds;
@override@JsonKey() final  bool completed;
@override@JsonKey() final  int viewCount;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime updatedAt;

/// Create a copy of WatchProgressModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchProgressModelCopyWith<_WatchProgressModel> get copyWith => __$WatchProgressModelCopyWithImpl<_WatchProgressModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WatchProgressModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchProgressModel&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.lastPosition, lastPosition) || other.lastPosition == lastPosition)&&(identical(other.watchedSeconds, watchedSeconds) || other.watchedSeconds == watchedSeconds)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.viewCount, viewCount) || other.viewCount == viewCount)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,lastPosition,watchedSeconds,completed,viewCount,updatedAt);

@override
String toString() {
  return 'WatchProgressModel(lessonId: $lessonId, lastPosition: $lastPosition, watchedSeconds: $watchedSeconds, completed: $completed, viewCount: $viewCount, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$WatchProgressModelCopyWith<$Res> implements $WatchProgressModelCopyWith<$Res> {
  factory _$WatchProgressModelCopyWith(_WatchProgressModel value, $Res Function(_WatchProgressModel) _then) = __$WatchProgressModelCopyWithImpl;
@override @useResult
$Res call({
 String lessonId, int lastPosition, int watchedSeconds, bool completed, int viewCount,@JsonKey(fromJson: dateTimeFromJson) DateTime updatedAt
});




}
/// @nodoc
class __$WatchProgressModelCopyWithImpl<$Res>
    implements _$WatchProgressModelCopyWith<$Res> {
  __$WatchProgressModelCopyWithImpl(this._self, this._then);

  final _WatchProgressModel _self;
  final $Res Function(_WatchProgressModel) _then;

/// Create a copy of WatchProgressModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lessonId = null,Object? lastPosition = null,Object? watchedSeconds = null,Object? completed = null,Object? viewCount = null,Object? updatedAt = null,}) {
  return _then(_WatchProgressModel(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,lastPosition: null == lastPosition ? _self.lastPosition : lastPosition // ignore: cast_nullable_to_non_nullable
as int,watchedSeconds: null == watchedSeconds ? _self.watchedSeconds : watchedSeconds // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,viewCount: null == viewCount ? _self.viewCount : viewCount // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
