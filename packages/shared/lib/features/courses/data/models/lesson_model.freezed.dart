// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LessonAttachmentModel {

 String get attachmentId; String get name; String get storagePath; String get contentType; int get size;
/// Create a copy of LessonAttachmentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonAttachmentModelCopyWith<LessonAttachmentModel> get copyWith => _$LessonAttachmentModelCopyWithImpl<LessonAttachmentModel>(this as LessonAttachmentModel, _$identity);

  /// Serializes this LessonAttachmentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonAttachmentModel&&(identical(other.attachmentId, attachmentId) || other.attachmentId == attachmentId)&&(identical(other.name, name) || other.name == name)&&(identical(other.storagePath, storagePath) || other.storagePath == storagePath)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attachmentId,name,storagePath,contentType,size);

@override
String toString() {
  return 'LessonAttachmentModel(attachmentId: $attachmentId, name: $name, storagePath: $storagePath, contentType: $contentType, size: $size)';
}


}

/// @nodoc
abstract mixin class $LessonAttachmentModelCopyWith<$Res>  {
  factory $LessonAttachmentModelCopyWith(LessonAttachmentModel value, $Res Function(LessonAttachmentModel) _then) = _$LessonAttachmentModelCopyWithImpl;
@useResult
$Res call({
 String attachmentId, String name, String storagePath, String contentType, int size
});




}
/// @nodoc
class _$LessonAttachmentModelCopyWithImpl<$Res>
    implements $LessonAttachmentModelCopyWith<$Res> {
  _$LessonAttachmentModelCopyWithImpl(this._self, this._then);

  final LessonAttachmentModel _self;
  final $Res Function(LessonAttachmentModel) _then;

/// Create a copy of LessonAttachmentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attachmentId = null,Object? name = null,Object? storagePath = null,Object? contentType = null,Object? size = null,}) {
  return _then(_self.copyWith(
attachmentId: null == attachmentId ? _self.attachmentId : attachmentId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,storagePath: null == storagePath ? _self.storagePath : storagePath // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LessonAttachmentModel].
extension LessonAttachmentModelPatterns on LessonAttachmentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonAttachmentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonAttachmentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonAttachmentModel value)  $default,){
final _that = this;
switch (_that) {
case _LessonAttachmentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonAttachmentModel value)?  $default,){
final _that = this;
switch (_that) {
case _LessonAttachmentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String attachmentId,  String name,  String storagePath,  String contentType,  int size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonAttachmentModel() when $default != null:
return $default(_that.attachmentId,_that.name,_that.storagePath,_that.contentType,_that.size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String attachmentId,  String name,  String storagePath,  String contentType,  int size)  $default,) {final _that = this;
switch (_that) {
case _LessonAttachmentModel():
return $default(_that.attachmentId,_that.name,_that.storagePath,_that.contentType,_that.size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String attachmentId,  String name,  String storagePath,  String contentType,  int size)?  $default,) {final _that = this;
switch (_that) {
case _LessonAttachmentModel() when $default != null:
return $default(_that.attachmentId,_that.name,_that.storagePath,_that.contentType,_that.size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LessonAttachmentModel extends LessonAttachmentModel {
  const _LessonAttachmentModel({required this.attachmentId, required this.name, required this.storagePath, this.contentType = 'application/pdf', this.size = 0}): super._();
  factory _LessonAttachmentModel.fromJson(Map<String, dynamic> json) => _$LessonAttachmentModelFromJson(json);

@override final  String attachmentId;
@override final  String name;
@override final  String storagePath;
@override@JsonKey() final  String contentType;
@override@JsonKey() final  int size;

/// Create a copy of LessonAttachmentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonAttachmentModelCopyWith<_LessonAttachmentModel> get copyWith => __$LessonAttachmentModelCopyWithImpl<_LessonAttachmentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonAttachmentModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonAttachmentModel&&(identical(other.attachmentId, attachmentId) || other.attachmentId == attachmentId)&&(identical(other.name, name) || other.name == name)&&(identical(other.storagePath, storagePath) || other.storagePath == storagePath)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attachmentId,name,storagePath,contentType,size);

@override
String toString() {
  return 'LessonAttachmentModel(attachmentId: $attachmentId, name: $name, storagePath: $storagePath, contentType: $contentType, size: $size)';
}


}

/// @nodoc
abstract mixin class _$LessonAttachmentModelCopyWith<$Res> implements $LessonAttachmentModelCopyWith<$Res> {
  factory _$LessonAttachmentModelCopyWith(_LessonAttachmentModel value, $Res Function(_LessonAttachmentModel) _then) = __$LessonAttachmentModelCopyWithImpl;
@override @useResult
$Res call({
 String attachmentId, String name, String storagePath, String contentType, int size
});




}
/// @nodoc
class __$LessonAttachmentModelCopyWithImpl<$Res>
    implements _$LessonAttachmentModelCopyWith<$Res> {
  __$LessonAttachmentModelCopyWithImpl(this._self, this._then);

  final _LessonAttachmentModel _self;
  final $Res Function(_LessonAttachmentModel) _then;

/// Create a copy of LessonAttachmentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attachmentId = null,Object? name = null,Object? storagePath = null,Object? contentType = null,Object? size = null,}) {
  return _then(_LessonAttachmentModel(
attachmentId: null == attachmentId ? _self.attachmentId : attachmentId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,storagePath: null == storagePath ? _self.storagePath : storagePath // ignore: cast_nullable_to_non_nullable
as String,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LessonModel {

 String get id; String get courseId; String get title; int get order; int get durationSec; String? get thumbnail; List<LessonAttachmentModel> get attachments; String? get homeworkId; String? get prerequisiteLessonId; bool get isPublished;@JsonKey(fromJson: dateTimeFromJson) DateTime get createdAt;@JsonKey(fromJson: dateTimeFromJson) DateTime get updatedAt;
/// Create a copy of LessonModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonModelCopyWith<LessonModel> get copyWith => _$LessonModelCopyWithImpl<LessonModel>(this as LessonModel, _$identity);

  /// Serializes this LessonModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonModel&&(identical(other.id, id) || other.id == id)&&(identical(other.courseId, courseId) || other.courseId == courseId)&&(identical(other.title, title) || other.title == title)&&(identical(other.order, order) || other.order == order)&&(identical(other.durationSec, durationSec) || other.durationSec == durationSec)&&(identical(other.thumbnail, thumbnail) || other.thumbnail == thumbnail)&&const DeepCollectionEquality().equals(other.attachments, attachments)&&(identical(other.homeworkId, homeworkId) || other.homeworkId == homeworkId)&&(identical(other.prerequisiteLessonId, prerequisiteLessonId) || other.prerequisiteLessonId == prerequisiteLessonId)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,courseId,title,order,durationSec,thumbnail,const DeepCollectionEquality().hash(attachments),homeworkId,prerequisiteLessonId,isPublished,createdAt,updatedAt);

@override
String toString() {
  return 'LessonModel(id: $id, courseId: $courseId, title: $title, order: $order, durationSec: $durationSec, thumbnail: $thumbnail, attachments: $attachments, homeworkId: $homeworkId, prerequisiteLessonId: $prerequisiteLessonId, isPublished: $isPublished, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $LessonModelCopyWith<$Res>  {
  factory $LessonModelCopyWith(LessonModel value, $Res Function(LessonModel) _then) = _$LessonModelCopyWithImpl;
@useResult
$Res call({
 String id, String courseId, String title, int order, int durationSec, String? thumbnail, List<LessonAttachmentModel> attachments, String? homeworkId, String? prerequisiteLessonId, bool isPublished,@JsonKey(fromJson: dateTimeFromJson) DateTime createdAt,@JsonKey(fromJson: dateTimeFromJson) DateTime updatedAt
});




}
/// @nodoc
class _$LessonModelCopyWithImpl<$Res>
    implements $LessonModelCopyWith<$Res> {
  _$LessonModelCopyWithImpl(this._self, this._then);

  final LessonModel _self;
  final $Res Function(LessonModel) _then;

/// Create a copy of LessonModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? courseId = null,Object? title = null,Object? order = null,Object? durationSec = null,Object? thumbnail = freezed,Object? attachments = null,Object? homeworkId = freezed,Object? prerequisiteLessonId = freezed,Object? isPublished = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,courseId: null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,durationSec: null == durationSec ? _self.durationSec : durationSec // ignore: cast_nullable_to_non_nullable
as int,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<LessonAttachmentModel>,homeworkId: freezed == homeworkId ? _self.homeworkId : homeworkId // ignore: cast_nullable_to_non_nullable
as String?,prerequisiteLessonId: freezed == prerequisiteLessonId ? _self.prerequisiteLessonId : prerequisiteLessonId // ignore: cast_nullable_to_non_nullable
as String?,isPublished: null == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [LessonModel].
extension LessonModelPatterns on LessonModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonModel value)  $default,){
final _that = this;
switch (_that) {
case _LessonModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonModel value)?  $default,){
final _that = this;
switch (_that) {
case _LessonModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String courseId,  String title,  int order,  int durationSec,  String? thumbnail,  List<LessonAttachmentModel> attachments,  String? homeworkId,  String? prerequisiteLessonId,  bool isPublished, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonModel() when $default != null:
return $default(_that.id,_that.courseId,_that.title,_that.order,_that.durationSec,_that.thumbnail,_that.attachments,_that.homeworkId,_that.prerequisiteLessonId,_that.isPublished,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String courseId,  String title,  int order,  int durationSec,  String? thumbnail,  List<LessonAttachmentModel> attachments,  String? homeworkId,  String? prerequisiteLessonId,  bool isPublished, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _LessonModel():
return $default(_that.id,_that.courseId,_that.title,_that.order,_that.durationSec,_that.thumbnail,_that.attachments,_that.homeworkId,_that.prerequisiteLessonId,_that.isPublished,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String courseId,  String title,  int order,  int durationSec,  String? thumbnail,  List<LessonAttachmentModel> attachments,  String? homeworkId,  String? prerequisiteLessonId,  bool isPublished, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _LessonModel() when $default != null:
return $default(_that.id,_that.courseId,_that.title,_that.order,_that.durationSec,_that.thumbnail,_that.attachments,_that.homeworkId,_that.prerequisiteLessonId,_that.isPublished,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LessonModel extends LessonModel {
  const _LessonModel({required this.id, required this.courseId, required this.title, this.order = 0, this.durationSec = 0, this.thumbnail, final  List<LessonAttachmentModel> attachments = const [], this.homeworkId, this.prerequisiteLessonId, this.isPublished = false, @JsonKey(fromJson: dateTimeFromJson) required this.createdAt, @JsonKey(fromJson: dateTimeFromJson) required this.updatedAt}): _attachments = attachments,super._();
  factory _LessonModel.fromJson(Map<String, dynamic> json) => _$LessonModelFromJson(json);

@override final  String id;
@override final  String courseId;
@override final  String title;
@override@JsonKey() final  int order;
@override@JsonKey() final  int durationSec;
@override final  String? thumbnail;
 final  List<LessonAttachmentModel> _attachments;
@override@JsonKey() List<LessonAttachmentModel> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}

@override final  String? homeworkId;
@override final  String? prerequisiteLessonId;
@override@JsonKey() final  bool isPublished;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime createdAt;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime updatedAt;

/// Create a copy of LessonModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonModelCopyWith<_LessonModel> get copyWith => __$LessonModelCopyWithImpl<_LessonModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonModel&&(identical(other.id, id) || other.id == id)&&(identical(other.courseId, courseId) || other.courseId == courseId)&&(identical(other.title, title) || other.title == title)&&(identical(other.order, order) || other.order == order)&&(identical(other.durationSec, durationSec) || other.durationSec == durationSec)&&(identical(other.thumbnail, thumbnail) || other.thumbnail == thumbnail)&&const DeepCollectionEquality().equals(other._attachments, _attachments)&&(identical(other.homeworkId, homeworkId) || other.homeworkId == homeworkId)&&(identical(other.prerequisiteLessonId, prerequisiteLessonId) || other.prerequisiteLessonId == prerequisiteLessonId)&&(identical(other.isPublished, isPublished) || other.isPublished == isPublished)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,courseId,title,order,durationSec,thumbnail,const DeepCollectionEquality().hash(_attachments),homeworkId,prerequisiteLessonId,isPublished,createdAt,updatedAt);

@override
String toString() {
  return 'LessonModel(id: $id, courseId: $courseId, title: $title, order: $order, durationSec: $durationSec, thumbnail: $thumbnail, attachments: $attachments, homeworkId: $homeworkId, prerequisiteLessonId: $prerequisiteLessonId, isPublished: $isPublished, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$LessonModelCopyWith<$Res> implements $LessonModelCopyWith<$Res> {
  factory _$LessonModelCopyWith(_LessonModel value, $Res Function(_LessonModel) _then) = __$LessonModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String courseId, String title, int order, int durationSec, String? thumbnail, List<LessonAttachmentModel> attachments, String? homeworkId, String? prerequisiteLessonId, bool isPublished,@JsonKey(fromJson: dateTimeFromJson) DateTime createdAt,@JsonKey(fromJson: dateTimeFromJson) DateTime updatedAt
});




}
/// @nodoc
class __$LessonModelCopyWithImpl<$Res>
    implements _$LessonModelCopyWith<$Res> {
  __$LessonModelCopyWithImpl(this._self, this._then);

  final _LessonModel _self;
  final $Res Function(_LessonModel) _then;

/// Create a copy of LessonModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? courseId = null,Object? title = null,Object? order = null,Object? durationSec = null,Object? thumbnail = freezed,Object? attachments = null,Object? homeworkId = freezed,Object? prerequisiteLessonId = freezed,Object? isPublished = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_LessonModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,courseId: null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,durationSec: null == durationSec ? _self.durationSec : durationSec // ignore: cast_nullable_to_non_nullable
as int,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<LessonAttachmentModel>,homeworkId: freezed == homeworkId ? _self.homeworkId : homeworkId // ignore: cast_nullable_to_non_nullable
as String?,prerequisiteLessonId: freezed == prerequisiteLessonId ? _self.prerequisiteLessonId : prerequisiteLessonId // ignore: cast_nullable_to_non_nullable
as String?,isPublished: null == isPublished ? _self.isPublished : isPublished // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
