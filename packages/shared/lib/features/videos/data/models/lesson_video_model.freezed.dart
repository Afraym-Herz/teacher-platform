// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_video_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PendingVideoModel {

 String get videoId; String get status; String? get error;
/// Create a copy of PendingVideoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingVideoModelCopyWith<PendingVideoModel> get copyWith => _$PendingVideoModelCopyWithImpl<PendingVideoModel>(this as PendingVideoModel, _$identity);

  /// Serializes this PendingVideoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingVideoModel&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,videoId,status,error);

@override
String toString() {
  return 'PendingVideoModel(videoId: $videoId, status: $status, error: $error)';
}


}

/// @nodoc
abstract mixin class $PendingVideoModelCopyWith<$Res>  {
  factory $PendingVideoModelCopyWith(PendingVideoModel value, $Res Function(PendingVideoModel) _then) = _$PendingVideoModelCopyWithImpl;
@useResult
$Res call({
 String videoId, String status, String? error
});




}
/// @nodoc
class _$PendingVideoModelCopyWithImpl<$Res>
    implements $PendingVideoModelCopyWith<$Res> {
  _$PendingVideoModelCopyWithImpl(this._self, this._then);

  final PendingVideoModel _self;
  final $Res Function(PendingVideoModel) _then;

/// Create a copy of PendingVideoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? videoId = null,Object? status = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingVideoModel].
extension PendingVideoModelPatterns on PendingVideoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingVideoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingVideoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingVideoModel value)  $default,){
final _that = this;
switch (_that) {
case _PendingVideoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingVideoModel value)?  $default,){
final _that = this;
switch (_that) {
case _PendingVideoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String videoId,  String status,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingVideoModel() when $default != null:
return $default(_that.videoId,_that.status,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String videoId,  String status,  String? error)  $default,) {final _that = this;
switch (_that) {
case _PendingVideoModel():
return $default(_that.videoId,_that.status,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String videoId,  String status,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _PendingVideoModel() when $default != null:
return $default(_that.videoId,_that.status,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingVideoModel extends PendingVideoModel {
  const _PendingVideoModel({required this.videoId, required this.status, this.error}): super._();
  factory _PendingVideoModel.fromJson(Map<String, dynamic> json) => _$PendingVideoModelFromJson(json);

@override final  String videoId;
@override final  String status;
@override final  String? error;

/// Create a copy of PendingVideoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingVideoModelCopyWith<_PendingVideoModel> get copyWith => __$PendingVideoModelCopyWithImpl<_PendingVideoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingVideoModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingVideoModel&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,videoId,status,error);

@override
String toString() {
  return 'PendingVideoModel(videoId: $videoId, status: $status, error: $error)';
}


}

/// @nodoc
abstract mixin class _$PendingVideoModelCopyWith<$Res> implements $PendingVideoModelCopyWith<$Res> {
  factory _$PendingVideoModelCopyWith(_PendingVideoModel value, $Res Function(_PendingVideoModel) _then) = __$PendingVideoModelCopyWithImpl;
@override @useResult
$Res call({
 String videoId, String status, String? error
});




}
/// @nodoc
class __$PendingVideoModelCopyWithImpl<$Res>
    implements _$PendingVideoModelCopyWith<$Res> {
  __$PendingVideoModelCopyWithImpl(this._self, this._then);

  final _PendingVideoModel _self;
  final $Res Function(_PendingVideoModel) _then;

/// Create a copy of PendingVideoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? videoId = null,Object? status = null,Object? error = freezed,}) {
  return _then(_PendingVideoModel(
videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LessonVideoModel {

 String get lessonId; String get provider; String get libraryId; String get videoId; String get hlsUrl; String get thumbnailUrl; int get durationSec; String get status; String? get error; PendingVideoModel? get pendingVideo;@JsonKey(fromJson: dateTimeFromJson) DateTime get uploadedAt; String get uploadedBy;@JsonKey(fromJson: dateTimeFromJson) DateTime get updatedAt;
/// Create a copy of LessonVideoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonVideoModelCopyWith<LessonVideoModel> get copyWith => _$LessonVideoModelCopyWithImpl<LessonVideoModel>(this as LessonVideoModel, _$identity);

  /// Serializes this LessonVideoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonVideoModel&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.hlsUrl, hlsUrl) || other.hlsUrl == hlsUrl)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.durationSec, durationSec) || other.durationSec == durationSec)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error)&&(identical(other.pendingVideo, pendingVideo) || other.pendingVideo == pendingVideo)&&(identical(other.uploadedAt, uploadedAt) || other.uploadedAt == uploadedAt)&&(identical(other.uploadedBy, uploadedBy) || other.uploadedBy == uploadedBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,provider,libraryId,videoId,hlsUrl,thumbnailUrl,durationSec,status,error,pendingVideo,uploadedAt,uploadedBy,updatedAt);

@override
String toString() {
  return 'LessonVideoModel(lessonId: $lessonId, provider: $provider, libraryId: $libraryId, videoId: $videoId, hlsUrl: $hlsUrl, thumbnailUrl: $thumbnailUrl, durationSec: $durationSec, status: $status, error: $error, pendingVideo: $pendingVideo, uploadedAt: $uploadedAt, uploadedBy: $uploadedBy, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $LessonVideoModelCopyWith<$Res>  {
  factory $LessonVideoModelCopyWith(LessonVideoModel value, $Res Function(LessonVideoModel) _then) = _$LessonVideoModelCopyWithImpl;
@useResult
$Res call({
 String lessonId, String provider, String libraryId, String videoId, String hlsUrl, String thumbnailUrl, int durationSec, String status, String? error, PendingVideoModel? pendingVideo,@JsonKey(fromJson: dateTimeFromJson) DateTime uploadedAt, String uploadedBy,@JsonKey(fromJson: dateTimeFromJson) DateTime updatedAt
});


$PendingVideoModelCopyWith<$Res>? get pendingVideo;

}
/// @nodoc
class _$LessonVideoModelCopyWithImpl<$Res>
    implements $LessonVideoModelCopyWith<$Res> {
  _$LessonVideoModelCopyWithImpl(this._self, this._then);

  final LessonVideoModel _self;
  final $Res Function(LessonVideoModel) _then;

/// Create a copy of LessonVideoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lessonId = null,Object? provider = null,Object? libraryId = null,Object? videoId = null,Object? hlsUrl = null,Object? thumbnailUrl = null,Object? durationSec = null,Object? status = null,Object? error = freezed,Object? pendingVideo = freezed,Object? uploadedAt = null,Object? uploadedBy = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as String,hlsUrl: null == hlsUrl ? _self.hlsUrl : hlsUrl // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: null == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,durationSec: null == durationSec ? _self.durationSec : durationSec // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,pendingVideo: freezed == pendingVideo ? _self.pendingVideo : pendingVideo // ignore: cast_nullable_to_non_nullable
as PendingVideoModel?,uploadedAt: null == uploadedAt ? _self.uploadedAt : uploadedAt // ignore: cast_nullable_to_non_nullable
as DateTime,uploadedBy: null == uploadedBy ? _self.uploadedBy : uploadedBy // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of LessonVideoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PendingVideoModelCopyWith<$Res>? get pendingVideo {
    if (_self.pendingVideo == null) {
    return null;
  }

  return $PendingVideoModelCopyWith<$Res>(_self.pendingVideo!, (value) {
    return _then(_self.copyWith(pendingVideo: value));
  });
}
}


/// Adds pattern-matching-related methods to [LessonVideoModel].
extension LessonVideoModelPatterns on LessonVideoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonVideoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonVideoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonVideoModel value)  $default,){
final _that = this;
switch (_that) {
case _LessonVideoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonVideoModel value)?  $default,){
final _that = this;
switch (_that) {
case _LessonVideoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lessonId,  String provider,  String libraryId,  String videoId,  String hlsUrl,  String thumbnailUrl,  int durationSec,  String status,  String? error,  PendingVideoModel? pendingVideo, @JsonKey(fromJson: dateTimeFromJson)  DateTime uploadedAt,  String uploadedBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonVideoModel() when $default != null:
return $default(_that.lessonId,_that.provider,_that.libraryId,_that.videoId,_that.hlsUrl,_that.thumbnailUrl,_that.durationSec,_that.status,_that.error,_that.pendingVideo,_that.uploadedAt,_that.uploadedBy,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lessonId,  String provider,  String libraryId,  String videoId,  String hlsUrl,  String thumbnailUrl,  int durationSec,  String status,  String? error,  PendingVideoModel? pendingVideo, @JsonKey(fromJson: dateTimeFromJson)  DateTime uploadedAt,  String uploadedBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _LessonVideoModel():
return $default(_that.lessonId,_that.provider,_that.libraryId,_that.videoId,_that.hlsUrl,_that.thumbnailUrl,_that.durationSec,_that.status,_that.error,_that.pendingVideo,_that.uploadedAt,_that.uploadedBy,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lessonId,  String provider,  String libraryId,  String videoId,  String hlsUrl,  String thumbnailUrl,  int durationSec,  String status,  String? error,  PendingVideoModel? pendingVideo, @JsonKey(fromJson: dateTimeFromJson)  DateTime uploadedAt,  String uploadedBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _LessonVideoModel() when $default != null:
return $default(_that.lessonId,_that.provider,_that.libraryId,_that.videoId,_that.hlsUrl,_that.thumbnailUrl,_that.durationSec,_that.status,_that.error,_that.pendingVideo,_that.uploadedAt,_that.uploadedBy,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LessonVideoModel extends LessonVideoModel {
  const _LessonVideoModel({required this.lessonId, this.provider = FirebaseConstants.bunnyProvider, required this.libraryId, required this.videoId, this.hlsUrl = '', this.thumbnailUrl = '', this.durationSec = 0, required this.status, this.error, this.pendingVideo, @JsonKey(fromJson: dateTimeFromJson) required this.uploadedAt, this.uploadedBy = '', @JsonKey(fromJson: dateTimeFromJson) required this.updatedAt}): super._();
  factory _LessonVideoModel.fromJson(Map<String, dynamic> json) => _$LessonVideoModelFromJson(json);

@override final  String lessonId;
@override@JsonKey() final  String provider;
@override final  String libraryId;
@override final  String videoId;
@override@JsonKey() final  String hlsUrl;
@override@JsonKey() final  String thumbnailUrl;
@override@JsonKey() final  int durationSec;
@override final  String status;
@override final  String? error;
@override final  PendingVideoModel? pendingVideo;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime uploadedAt;
@override@JsonKey() final  String uploadedBy;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime updatedAt;

/// Create a copy of LessonVideoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonVideoModelCopyWith<_LessonVideoModel> get copyWith => __$LessonVideoModelCopyWithImpl<_LessonVideoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonVideoModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonVideoModel&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.libraryId, libraryId) || other.libraryId == libraryId)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.hlsUrl, hlsUrl) || other.hlsUrl == hlsUrl)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.durationSec, durationSec) || other.durationSec == durationSec)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error)&&(identical(other.pendingVideo, pendingVideo) || other.pendingVideo == pendingVideo)&&(identical(other.uploadedAt, uploadedAt) || other.uploadedAt == uploadedAt)&&(identical(other.uploadedBy, uploadedBy) || other.uploadedBy == uploadedBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,provider,libraryId,videoId,hlsUrl,thumbnailUrl,durationSec,status,error,pendingVideo,uploadedAt,uploadedBy,updatedAt);

@override
String toString() {
  return 'LessonVideoModel(lessonId: $lessonId, provider: $provider, libraryId: $libraryId, videoId: $videoId, hlsUrl: $hlsUrl, thumbnailUrl: $thumbnailUrl, durationSec: $durationSec, status: $status, error: $error, pendingVideo: $pendingVideo, uploadedAt: $uploadedAt, uploadedBy: $uploadedBy, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$LessonVideoModelCopyWith<$Res> implements $LessonVideoModelCopyWith<$Res> {
  factory _$LessonVideoModelCopyWith(_LessonVideoModel value, $Res Function(_LessonVideoModel) _then) = __$LessonVideoModelCopyWithImpl;
@override @useResult
$Res call({
 String lessonId, String provider, String libraryId, String videoId, String hlsUrl, String thumbnailUrl, int durationSec, String status, String? error, PendingVideoModel? pendingVideo,@JsonKey(fromJson: dateTimeFromJson) DateTime uploadedAt, String uploadedBy,@JsonKey(fromJson: dateTimeFromJson) DateTime updatedAt
});


@override $PendingVideoModelCopyWith<$Res>? get pendingVideo;

}
/// @nodoc
class __$LessonVideoModelCopyWithImpl<$Res>
    implements _$LessonVideoModelCopyWith<$Res> {
  __$LessonVideoModelCopyWithImpl(this._self, this._then);

  final _LessonVideoModel _self;
  final $Res Function(_LessonVideoModel) _then;

/// Create a copy of LessonVideoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lessonId = null,Object? provider = null,Object? libraryId = null,Object? videoId = null,Object? hlsUrl = null,Object? thumbnailUrl = null,Object? durationSec = null,Object? status = null,Object? error = freezed,Object? pendingVideo = freezed,Object? uploadedAt = null,Object? uploadedBy = null,Object? updatedAt = null,}) {
  return _then(_LessonVideoModel(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,libraryId: null == libraryId ? _self.libraryId : libraryId // ignore: cast_nullable_to_non_nullable
as String,videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as String,hlsUrl: null == hlsUrl ? _self.hlsUrl : hlsUrl // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: null == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,durationSec: null == durationSec ? _self.durationSec : durationSec // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,pendingVideo: freezed == pendingVideo ? _self.pendingVideo : pendingVideo // ignore: cast_nullable_to_non_nullable
as PendingVideoModel?,uploadedAt: null == uploadedAt ? _self.uploadedAt : uploadedAt // ignore: cast_nullable_to_non_nullable
as DateTime,uploadedBy: null == uploadedBy ? _self.uploadedBy : uploadedBy // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of LessonVideoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PendingVideoModelCopyWith<$Res>? get pendingVideo {
    if (_self.pendingVideo == null) {
    return null;
  }

  return $PendingVideoModelCopyWith<$Res>(_self.pendingVideo!, (value) {
    return _then(_self.copyWith(pendingVideo: value));
  });
}
}

// dart format on
