// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unlock_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnlockCodeModel {

 String get codeHash; String get targetId; String get status; String get batchId;@JsonKey(fromJson: dateTimeFromJson) DateTime get createdAt; String? get usedBy;@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? get usedAt;
/// Create a copy of UnlockCodeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnlockCodeModelCopyWith<UnlockCodeModel> get copyWith => _$UnlockCodeModelCopyWithImpl<UnlockCodeModel>(this as UnlockCodeModel, _$identity);

  /// Serializes this UnlockCodeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnlockCodeModel&&(identical(other.codeHash, codeHash) || other.codeHash == codeHash)&&(identical(other.targetId, targetId) || other.targetId == targetId)&&(identical(other.status, status) || other.status == status)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.usedBy, usedBy) || other.usedBy == usedBy)&&(identical(other.usedAt, usedAt) || other.usedAt == usedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,codeHash,targetId,status,batchId,createdAt,usedBy,usedAt);

@override
String toString() {
  return 'UnlockCodeModel(codeHash: $codeHash, targetId: $targetId, status: $status, batchId: $batchId, createdAt: $createdAt, usedBy: $usedBy, usedAt: $usedAt)';
}


}

/// @nodoc
abstract mixin class $UnlockCodeModelCopyWith<$Res>  {
  factory $UnlockCodeModelCopyWith(UnlockCodeModel value, $Res Function(UnlockCodeModel) _then) = _$UnlockCodeModelCopyWithImpl;
@useResult
$Res call({
 String codeHash, String targetId, String status, String batchId,@JsonKey(fromJson: dateTimeFromJson) DateTime createdAt, String? usedBy,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? usedAt
});




}
/// @nodoc
class _$UnlockCodeModelCopyWithImpl<$Res>
    implements $UnlockCodeModelCopyWith<$Res> {
  _$UnlockCodeModelCopyWithImpl(this._self, this._then);

  final UnlockCodeModel _self;
  final $Res Function(UnlockCodeModel) _then;

/// Create a copy of UnlockCodeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? codeHash = null,Object? targetId = null,Object? status = null,Object? batchId = null,Object? createdAt = null,Object? usedBy = freezed,Object? usedAt = freezed,}) {
  return _then(_self.copyWith(
codeHash: null == codeHash ? _self.codeHash : codeHash // ignore: cast_nullable_to_non_nullable
as String,targetId: null == targetId ? _self.targetId : targetId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,usedBy: freezed == usedBy ? _self.usedBy : usedBy // ignore: cast_nullable_to_non_nullable
as String?,usedAt: freezed == usedAt ? _self.usedAt : usedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [UnlockCodeModel].
extension UnlockCodeModelPatterns on UnlockCodeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UnlockCodeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UnlockCodeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UnlockCodeModel value)  $default,){
final _that = this;
switch (_that) {
case _UnlockCodeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UnlockCodeModel value)?  $default,){
final _that = this;
switch (_that) {
case _UnlockCodeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String codeHash,  String targetId,  String status,  String batchId, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt,  String? usedBy, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? usedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UnlockCodeModel() when $default != null:
return $default(_that.codeHash,_that.targetId,_that.status,_that.batchId,_that.createdAt,_that.usedBy,_that.usedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String codeHash,  String targetId,  String status,  String batchId, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt,  String? usedBy, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? usedAt)  $default,) {final _that = this;
switch (_that) {
case _UnlockCodeModel():
return $default(_that.codeHash,_that.targetId,_that.status,_that.batchId,_that.createdAt,_that.usedBy,_that.usedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String codeHash,  String targetId,  String status,  String batchId, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt,  String? usedBy, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? usedAt)?  $default,) {final _that = this;
switch (_that) {
case _UnlockCodeModel() when $default != null:
return $default(_that.codeHash,_that.targetId,_that.status,_that.batchId,_that.createdAt,_that.usedBy,_that.usedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UnlockCodeModel extends UnlockCodeModel {
  const _UnlockCodeModel({required this.codeHash, required this.targetId, required this.status, required this.batchId, @JsonKey(fromJson: dateTimeFromJson) required this.createdAt, this.usedBy, @JsonKey(fromJson: nullableDateTimeFromJson) this.usedAt}): super._();
  factory _UnlockCodeModel.fromJson(Map<String, dynamic> json) => _$UnlockCodeModelFromJson(json);

@override final  String codeHash;
@override final  String targetId;
@override final  String status;
@override final  String batchId;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime createdAt;
@override final  String? usedBy;
@override@JsonKey(fromJson: nullableDateTimeFromJson) final  DateTime? usedAt;

/// Create a copy of UnlockCodeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnlockCodeModelCopyWith<_UnlockCodeModel> get copyWith => __$UnlockCodeModelCopyWithImpl<_UnlockCodeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UnlockCodeModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnlockCodeModel&&(identical(other.codeHash, codeHash) || other.codeHash == codeHash)&&(identical(other.targetId, targetId) || other.targetId == targetId)&&(identical(other.status, status) || other.status == status)&&(identical(other.batchId, batchId) || other.batchId == batchId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.usedBy, usedBy) || other.usedBy == usedBy)&&(identical(other.usedAt, usedAt) || other.usedAt == usedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,codeHash,targetId,status,batchId,createdAt,usedBy,usedAt);

@override
String toString() {
  return 'UnlockCodeModel(codeHash: $codeHash, targetId: $targetId, status: $status, batchId: $batchId, createdAt: $createdAt, usedBy: $usedBy, usedAt: $usedAt)';
}


}

/// @nodoc
abstract mixin class _$UnlockCodeModelCopyWith<$Res> implements $UnlockCodeModelCopyWith<$Res> {
  factory _$UnlockCodeModelCopyWith(_UnlockCodeModel value, $Res Function(_UnlockCodeModel) _then) = __$UnlockCodeModelCopyWithImpl;
@override @useResult
$Res call({
 String codeHash, String targetId, String status, String batchId,@JsonKey(fromJson: dateTimeFromJson) DateTime createdAt, String? usedBy,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? usedAt
});




}
/// @nodoc
class __$UnlockCodeModelCopyWithImpl<$Res>
    implements _$UnlockCodeModelCopyWith<$Res> {
  __$UnlockCodeModelCopyWithImpl(this._self, this._then);

  final _UnlockCodeModel _self;
  final $Res Function(_UnlockCodeModel) _then;

/// Create a copy of UnlockCodeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? codeHash = null,Object? targetId = null,Object? status = null,Object? batchId = null,Object? createdAt = null,Object? usedBy = freezed,Object? usedAt = freezed,}) {
  return _then(_UnlockCodeModel(
codeHash: null == codeHash ? _self.codeHash : codeHash // ignore: cast_nullable_to_non_nullable
as String,targetId: null == targetId ? _self.targetId : targetId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,batchId: null == batchId ? _self.batchId : batchId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,usedBy: freezed == usedBy ? _self.usedBy : usedBy // ignore: cast_nullable_to_non_nullable
as String?,usedAt: freezed == usedAt ? _self.usedAt : usedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$CodeBatchModel {

 String get id; String get targetId; int get count; String? get note; String get createdBy;@JsonKey(fromJson: dateTimeFromJson) DateTime get createdAt;@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? get revokedAt; String? get revokedBy;
/// Create a copy of CodeBatchModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CodeBatchModelCopyWith<CodeBatchModel> get copyWith => _$CodeBatchModelCopyWithImpl<CodeBatchModel>(this as CodeBatchModel, _$identity);

  /// Serializes this CodeBatchModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CodeBatchModel&&(identical(other.id, id) || other.id == id)&&(identical(other.targetId, targetId) || other.targetId == targetId)&&(identical(other.count, count) || other.count == count)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.revokedAt, revokedAt) || other.revokedAt == revokedAt)&&(identical(other.revokedBy, revokedBy) || other.revokedBy == revokedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,targetId,count,note,createdBy,createdAt,revokedAt,revokedBy);

@override
String toString() {
  return 'CodeBatchModel(id: $id, targetId: $targetId, count: $count, note: $note, createdBy: $createdBy, createdAt: $createdAt, revokedAt: $revokedAt, revokedBy: $revokedBy)';
}


}

/// @nodoc
abstract mixin class $CodeBatchModelCopyWith<$Res>  {
  factory $CodeBatchModelCopyWith(CodeBatchModel value, $Res Function(CodeBatchModel) _then) = _$CodeBatchModelCopyWithImpl;
@useResult
$Res call({
 String id, String targetId, int count, String? note, String createdBy,@JsonKey(fromJson: dateTimeFromJson) DateTime createdAt,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? revokedAt, String? revokedBy
});




}
/// @nodoc
class _$CodeBatchModelCopyWithImpl<$Res>
    implements $CodeBatchModelCopyWith<$Res> {
  _$CodeBatchModelCopyWithImpl(this._self, this._then);

  final CodeBatchModel _self;
  final $Res Function(CodeBatchModel) _then;

/// Create a copy of CodeBatchModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? targetId = null,Object? count = null,Object? note = freezed,Object? createdBy = null,Object? createdAt = null,Object? revokedAt = freezed,Object? revokedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,targetId: null == targetId ? _self.targetId : targetId // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,revokedAt: freezed == revokedAt ? _self.revokedAt : revokedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,revokedBy: freezed == revokedBy ? _self.revokedBy : revokedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CodeBatchModel].
extension CodeBatchModelPatterns on CodeBatchModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CodeBatchModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CodeBatchModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CodeBatchModel value)  $default,){
final _that = this;
switch (_that) {
case _CodeBatchModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CodeBatchModel value)?  $default,){
final _that = this;
switch (_that) {
case _CodeBatchModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String targetId,  int count,  String? note,  String createdBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? revokedAt,  String? revokedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CodeBatchModel() when $default != null:
return $default(_that.id,_that.targetId,_that.count,_that.note,_that.createdBy,_that.createdAt,_that.revokedAt,_that.revokedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String targetId,  int count,  String? note,  String createdBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? revokedAt,  String? revokedBy)  $default,) {final _that = this;
switch (_that) {
case _CodeBatchModel():
return $default(_that.id,_that.targetId,_that.count,_that.note,_that.createdBy,_that.createdAt,_that.revokedAt,_that.revokedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String targetId,  int count,  String? note,  String createdBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? revokedAt,  String? revokedBy)?  $default,) {final _that = this;
switch (_that) {
case _CodeBatchModel() when $default != null:
return $default(_that.id,_that.targetId,_that.count,_that.note,_that.createdBy,_that.createdAt,_that.revokedAt,_that.revokedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CodeBatchModel extends CodeBatchModel {
  const _CodeBatchModel({required this.id, required this.targetId, required this.count, this.note, required this.createdBy, @JsonKey(fromJson: dateTimeFromJson) required this.createdAt, @JsonKey(fromJson: nullableDateTimeFromJson) this.revokedAt, this.revokedBy}): super._();
  factory _CodeBatchModel.fromJson(Map<String, dynamic> json) => _$CodeBatchModelFromJson(json);

@override final  String id;
@override final  String targetId;
@override final  int count;
@override final  String? note;
@override final  String createdBy;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime createdAt;
@override@JsonKey(fromJson: nullableDateTimeFromJson) final  DateTime? revokedAt;
@override final  String? revokedBy;

/// Create a copy of CodeBatchModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CodeBatchModelCopyWith<_CodeBatchModel> get copyWith => __$CodeBatchModelCopyWithImpl<_CodeBatchModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CodeBatchModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CodeBatchModel&&(identical(other.id, id) || other.id == id)&&(identical(other.targetId, targetId) || other.targetId == targetId)&&(identical(other.count, count) || other.count == count)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.revokedAt, revokedAt) || other.revokedAt == revokedAt)&&(identical(other.revokedBy, revokedBy) || other.revokedBy == revokedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,targetId,count,note,createdBy,createdAt,revokedAt,revokedBy);

@override
String toString() {
  return 'CodeBatchModel(id: $id, targetId: $targetId, count: $count, note: $note, createdBy: $createdBy, createdAt: $createdAt, revokedAt: $revokedAt, revokedBy: $revokedBy)';
}


}

/// @nodoc
abstract mixin class _$CodeBatchModelCopyWith<$Res> implements $CodeBatchModelCopyWith<$Res> {
  factory _$CodeBatchModelCopyWith(_CodeBatchModel value, $Res Function(_CodeBatchModel) _then) = __$CodeBatchModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String targetId, int count, String? note, String createdBy,@JsonKey(fromJson: dateTimeFromJson) DateTime createdAt,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? revokedAt, String? revokedBy
});




}
/// @nodoc
class __$CodeBatchModelCopyWithImpl<$Res>
    implements _$CodeBatchModelCopyWith<$Res> {
  __$CodeBatchModelCopyWithImpl(this._self, this._then);

  final _CodeBatchModel _self;
  final $Res Function(_CodeBatchModel) _then;

/// Create a copy of CodeBatchModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? targetId = null,Object? count = null,Object? note = freezed,Object? createdBy = null,Object? createdAt = null,Object? revokedAt = freezed,Object? revokedBy = freezed,}) {
  return _then(_CodeBatchModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,targetId: null == targetId ? _self.targetId : targetId // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,revokedAt: freezed == revokedAt ? _self.revokedAt : revokedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,revokedBy: freezed == revokedBy ? _self.revokedBy : revokedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LessonUnlockModel {

 String get lessonId; String get codeId; String get source;@JsonKey(fromJson: dateTimeFromJson) DateTime get unlockedAt;
/// Create a copy of LessonUnlockModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonUnlockModelCopyWith<LessonUnlockModel> get copyWith => _$LessonUnlockModelCopyWithImpl<LessonUnlockModel>(this as LessonUnlockModel, _$identity);

  /// Serializes this LessonUnlockModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonUnlockModel&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.codeId, codeId) || other.codeId == codeId)&&(identical(other.source, source) || other.source == source)&&(identical(other.unlockedAt, unlockedAt) || other.unlockedAt == unlockedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,codeId,source,unlockedAt);

@override
String toString() {
  return 'LessonUnlockModel(lessonId: $lessonId, codeId: $codeId, source: $source, unlockedAt: $unlockedAt)';
}


}

/// @nodoc
abstract mixin class $LessonUnlockModelCopyWith<$Res>  {
  factory $LessonUnlockModelCopyWith(LessonUnlockModel value, $Res Function(LessonUnlockModel) _then) = _$LessonUnlockModelCopyWithImpl;
@useResult
$Res call({
 String lessonId, String codeId, String source,@JsonKey(fromJson: dateTimeFromJson) DateTime unlockedAt
});




}
/// @nodoc
class _$LessonUnlockModelCopyWithImpl<$Res>
    implements $LessonUnlockModelCopyWith<$Res> {
  _$LessonUnlockModelCopyWithImpl(this._self, this._then);

  final LessonUnlockModel _self;
  final $Res Function(LessonUnlockModel) _then;

/// Create a copy of LessonUnlockModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lessonId = null,Object? codeId = null,Object? source = null,Object? unlockedAt = null,}) {
  return _then(_self.copyWith(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,codeId: null == codeId ? _self.codeId : codeId // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,unlockedAt: null == unlockedAt ? _self.unlockedAt : unlockedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [LessonUnlockModel].
extension LessonUnlockModelPatterns on LessonUnlockModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonUnlockModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonUnlockModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonUnlockModel value)  $default,){
final _that = this;
switch (_that) {
case _LessonUnlockModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonUnlockModel value)?  $default,){
final _that = this;
switch (_that) {
case _LessonUnlockModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lessonId,  String codeId,  String source, @JsonKey(fromJson: dateTimeFromJson)  DateTime unlockedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonUnlockModel() when $default != null:
return $default(_that.lessonId,_that.codeId,_that.source,_that.unlockedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lessonId,  String codeId,  String source, @JsonKey(fromJson: dateTimeFromJson)  DateTime unlockedAt)  $default,) {final _that = this;
switch (_that) {
case _LessonUnlockModel():
return $default(_that.lessonId,_that.codeId,_that.source,_that.unlockedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lessonId,  String codeId,  String source, @JsonKey(fromJson: dateTimeFromJson)  DateTime unlockedAt)?  $default,) {final _that = this;
switch (_that) {
case _LessonUnlockModel() when $default != null:
return $default(_that.lessonId,_that.codeId,_that.source,_that.unlockedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LessonUnlockModel extends LessonUnlockModel {
  const _LessonUnlockModel({required this.lessonId, required this.codeId, required this.source, @JsonKey(fromJson: dateTimeFromJson) required this.unlockedAt}): super._();
  factory _LessonUnlockModel.fromJson(Map<String, dynamic> json) => _$LessonUnlockModelFromJson(json);

@override final  String lessonId;
@override final  String codeId;
@override final  String source;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime unlockedAt;

/// Create a copy of LessonUnlockModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonUnlockModelCopyWith<_LessonUnlockModel> get copyWith => __$LessonUnlockModelCopyWithImpl<_LessonUnlockModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonUnlockModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonUnlockModel&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.codeId, codeId) || other.codeId == codeId)&&(identical(other.source, source) || other.source == source)&&(identical(other.unlockedAt, unlockedAt) || other.unlockedAt == unlockedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,codeId,source,unlockedAt);

@override
String toString() {
  return 'LessonUnlockModel(lessonId: $lessonId, codeId: $codeId, source: $source, unlockedAt: $unlockedAt)';
}


}

/// @nodoc
abstract mixin class _$LessonUnlockModelCopyWith<$Res> implements $LessonUnlockModelCopyWith<$Res> {
  factory _$LessonUnlockModelCopyWith(_LessonUnlockModel value, $Res Function(_LessonUnlockModel) _then) = __$LessonUnlockModelCopyWithImpl;
@override @useResult
$Res call({
 String lessonId, String codeId, String source,@JsonKey(fromJson: dateTimeFromJson) DateTime unlockedAt
});




}
/// @nodoc
class __$LessonUnlockModelCopyWithImpl<$Res>
    implements _$LessonUnlockModelCopyWith<$Res> {
  __$LessonUnlockModelCopyWithImpl(this._self, this._then);

  final _LessonUnlockModel _self;
  final $Res Function(_LessonUnlockModel) _then;

/// Create a copy of LessonUnlockModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lessonId = null,Object? codeId = null,Object? source = null,Object? unlockedAt = null,}) {
  return _then(_LessonUnlockModel(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,codeId: null == codeId ? _self.codeId : codeId // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,unlockedAt: null == unlockedAt ? _self.unlockedAt : unlockedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
