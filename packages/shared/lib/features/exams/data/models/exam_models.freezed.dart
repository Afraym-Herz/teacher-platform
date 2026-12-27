// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExamModel {

 String get id; String get title; String get desc;@JsonKey(fromJson: dateTimeFromJson) DateTime get startAt;@JsonKey(fromJson: dateTimeFromJson) DateTime get endAt; int get durationMin; bool get shuffle; double get totalPoints; String get status;@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? get gradedAt; String? get gradedBy;@JsonKey(fromJson: dateTimeFromJson) DateTime get createdAt;@JsonKey(fromJson: dateTimeFromJson) DateTime get updatedAt; String get createdBy;
/// Create a copy of ExamModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamModelCopyWith<ExamModel> get copyWith => _$ExamModelCopyWithImpl<ExamModel>(this as ExamModel, _$identity);

  /// Serializes this ExamModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.shuffle, shuffle) || other.shuffle == shuffle)&&(identical(other.totalPoints, totalPoints) || other.totalPoints == totalPoints)&&(identical(other.status, status) || other.status == status)&&(identical(other.gradedAt, gradedAt) || other.gradedAt == gradedAt)&&(identical(other.gradedBy, gradedBy) || other.gradedBy == gradedBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,desc,startAt,endAt,durationMin,shuffle,totalPoints,status,gradedAt,gradedBy,createdAt,updatedAt,createdBy);

@override
String toString() {
  return 'ExamModel(id: $id, title: $title, desc: $desc, startAt: $startAt, endAt: $endAt, durationMin: $durationMin, shuffle: $shuffle, totalPoints: $totalPoints, status: $status, gradedAt: $gradedAt, gradedBy: $gradedBy, createdAt: $createdAt, updatedAt: $updatedAt, createdBy: $createdBy)';
}


}

/// @nodoc
abstract mixin class $ExamModelCopyWith<$Res>  {
  factory $ExamModelCopyWith(ExamModel value, $Res Function(ExamModel) _then) = _$ExamModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, String desc,@JsonKey(fromJson: dateTimeFromJson) DateTime startAt,@JsonKey(fromJson: dateTimeFromJson) DateTime endAt, int durationMin, bool shuffle, double totalPoints, String status,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? gradedAt, String? gradedBy,@JsonKey(fromJson: dateTimeFromJson) DateTime createdAt,@JsonKey(fromJson: dateTimeFromJson) DateTime updatedAt, String createdBy
});




}
/// @nodoc
class _$ExamModelCopyWithImpl<$Res>
    implements $ExamModelCopyWith<$Res> {
  _$ExamModelCopyWithImpl(this._self, this._then);

  final ExamModel _self;
  final $Res Function(ExamModel) _then;

/// Create a copy of ExamModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? desc = null,Object? startAt = null,Object? endAt = null,Object? durationMin = null,Object? shuffle = null,Object? totalPoints = null,Object? status = null,Object? gradedAt = freezed,Object? gradedBy = freezed,Object? createdAt = null,Object? updatedAt = null,Object? createdBy = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,desc: null == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,shuffle: null == shuffle ? _self.shuffle : shuffle // ignore: cast_nullable_to_non_nullable
as bool,totalPoints: null == totalPoints ? _self.totalPoints : totalPoints // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,gradedAt: freezed == gradedAt ? _self.gradedAt : gradedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,gradedBy: freezed == gradedBy ? _self.gradedBy : gradedBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamModel].
extension ExamModelPatterns on ExamModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamModel value)  $default,){
final _that = this;
switch (_that) {
case _ExamModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamModel value)?  $default,){
final _that = this;
switch (_that) {
case _ExamModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String desc, @JsonKey(fromJson: dateTimeFromJson)  DateTime startAt, @JsonKey(fromJson: dateTimeFromJson)  DateTime endAt,  int durationMin,  bool shuffle,  double totalPoints,  String status, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? gradedAt,  String? gradedBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt,  String createdBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamModel() when $default != null:
return $default(_that.id,_that.title,_that.desc,_that.startAt,_that.endAt,_that.durationMin,_that.shuffle,_that.totalPoints,_that.status,_that.gradedAt,_that.gradedBy,_that.createdAt,_that.updatedAt,_that.createdBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String desc, @JsonKey(fromJson: dateTimeFromJson)  DateTime startAt, @JsonKey(fromJson: dateTimeFromJson)  DateTime endAt,  int durationMin,  bool shuffle,  double totalPoints,  String status, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? gradedAt,  String? gradedBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt,  String createdBy)  $default,) {final _that = this;
switch (_that) {
case _ExamModel():
return $default(_that.id,_that.title,_that.desc,_that.startAt,_that.endAt,_that.durationMin,_that.shuffle,_that.totalPoints,_that.status,_that.gradedAt,_that.gradedBy,_that.createdAt,_that.updatedAt,_that.createdBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String desc, @JsonKey(fromJson: dateTimeFromJson)  DateTime startAt, @JsonKey(fromJson: dateTimeFromJson)  DateTime endAt,  int durationMin,  bool shuffle,  double totalPoints,  String status, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? gradedAt,  String? gradedBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt,  String createdBy)?  $default,) {final _that = this;
switch (_that) {
case _ExamModel() when $default != null:
return $default(_that.id,_that.title,_that.desc,_that.startAt,_that.endAt,_that.durationMin,_that.shuffle,_that.totalPoints,_that.status,_that.gradedAt,_that.gradedBy,_that.createdAt,_that.updatedAt,_that.createdBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamModel extends ExamModel {
  const _ExamModel({required this.id, required this.title, this.desc = '', @JsonKey(fromJson: dateTimeFromJson) required this.startAt, @JsonKey(fromJson: dateTimeFromJson) required this.endAt, required this.durationMin, this.shuffle = false, this.totalPoints = 0.0, required this.status, @JsonKey(fromJson: nullableDateTimeFromJson) this.gradedAt, this.gradedBy, @JsonKey(fromJson: dateTimeFromJson) required this.createdAt, @JsonKey(fromJson: dateTimeFromJson) required this.updatedAt, this.createdBy = ''}): super._();
  factory _ExamModel.fromJson(Map<String, dynamic> json) => _$ExamModelFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey() final  String desc;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime startAt;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime endAt;
@override final  int durationMin;
@override@JsonKey() final  bool shuffle;
@override@JsonKey() final  double totalPoints;
@override final  String status;
@override@JsonKey(fromJson: nullableDateTimeFromJson) final  DateTime? gradedAt;
@override final  String? gradedBy;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime createdAt;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime updatedAt;
@override@JsonKey() final  String createdBy;

/// Create a copy of ExamModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamModelCopyWith<_ExamModel> get copyWith => __$ExamModelCopyWithImpl<_ExamModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.shuffle, shuffle) || other.shuffle == shuffle)&&(identical(other.totalPoints, totalPoints) || other.totalPoints == totalPoints)&&(identical(other.status, status) || other.status == status)&&(identical(other.gradedAt, gradedAt) || other.gradedAt == gradedAt)&&(identical(other.gradedBy, gradedBy) || other.gradedBy == gradedBy)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,desc,startAt,endAt,durationMin,shuffle,totalPoints,status,gradedAt,gradedBy,createdAt,updatedAt,createdBy);

@override
String toString() {
  return 'ExamModel(id: $id, title: $title, desc: $desc, startAt: $startAt, endAt: $endAt, durationMin: $durationMin, shuffle: $shuffle, totalPoints: $totalPoints, status: $status, gradedAt: $gradedAt, gradedBy: $gradedBy, createdAt: $createdAt, updatedAt: $updatedAt, createdBy: $createdBy)';
}


}

/// @nodoc
abstract mixin class _$ExamModelCopyWith<$Res> implements $ExamModelCopyWith<$Res> {
  factory _$ExamModelCopyWith(_ExamModel value, $Res Function(_ExamModel) _then) = __$ExamModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String desc,@JsonKey(fromJson: dateTimeFromJson) DateTime startAt,@JsonKey(fromJson: dateTimeFromJson) DateTime endAt, int durationMin, bool shuffle, double totalPoints, String status,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? gradedAt, String? gradedBy,@JsonKey(fromJson: dateTimeFromJson) DateTime createdAt,@JsonKey(fromJson: dateTimeFromJson) DateTime updatedAt, String createdBy
});




}
/// @nodoc
class __$ExamModelCopyWithImpl<$Res>
    implements _$ExamModelCopyWith<$Res> {
  __$ExamModelCopyWithImpl(this._self, this._then);

  final _ExamModel _self;
  final $Res Function(_ExamModel) _then;

/// Create a copy of ExamModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? desc = null,Object? startAt = null,Object? endAt = null,Object? durationMin = null,Object? shuffle = null,Object? totalPoints = null,Object? status = null,Object? gradedAt = freezed,Object? gradedBy = freezed,Object? createdAt = null,Object? updatedAt = null,Object? createdBy = null,}) {
  return _then(_ExamModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,desc: null == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,shuffle: null == shuffle ? _self.shuffle : shuffle // ignore: cast_nullable_to_non_nullable
as bool,totalPoints: null == totalPoints ? _self.totalPoints : totalPoints // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,gradedAt: freezed == gradedAt ? _self.gradedAt : gradedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,gradedBy: freezed == gradedBy ? _self.gradedBy : gradedBy // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ExamQuestionModel {

 String get id; int get order; String get type; String get text; String? get imagePath; List<QuestionOptionModel> get options; double get points;
/// Create a copy of ExamQuestionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamQuestionModelCopyWith<ExamQuestionModel> get copyWith => _$ExamQuestionModelCopyWithImpl<ExamQuestionModel>(this as ExamQuestionModel, _$identity);

  /// Serializes this ExamQuestionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamQuestionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.order, order) || other.order == order)&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&const DeepCollectionEquality().equals(other.options, options)&&(identical(other.points, points) || other.points == points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,order,type,text,imagePath,const DeepCollectionEquality().hash(options),points);

@override
String toString() {
  return 'ExamQuestionModel(id: $id, order: $order, type: $type, text: $text, imagePath: $imagePath, options: $options, points: $points)';
}


}

/// @nodoc
abstract mixin class $ExamQuestionModelCopyWith<$Res>  {
  factory $ExamQuestionModelCopyWith(ExamQuestionModel value, $Res Function(ExamQuestionModel) _then) = _$ExamQuestionModelCopyWithImpl;
@useResult
$Res call({
 String id, int order, String type, String text, String? imagePath, List<QuestionOptionModel> options, double points
});




}
/// @nodoc
class _$ExamQuestionModelCopyWithImpl<$Res>
    implements $ExamQuestionModelCopyWith<$Res> {
  _$ExamQuestionModelCopyWithImpl(this._self, this._then);

  final ExamQuestionModel _self;
  final $Res Function(ExamQuestionModel) _then;

/// Create a copy of ExamQuestionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? order = null,Object? type = null,Object? text = null,Object? imagePath = freezed,Object? options = null,Object? points = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<QuestionOptionModel>,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamQuestionModel].
extension ExamQuestionModelPatterns on ExamQuestionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamQuestionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamQuestionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamQuestionModel value)  $default,){
final _that = this;
switch (_that) {
case _ExamQuestionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamQuestionModel value)?  $default,){
final _that = this;
switch (_that) {
case _ExamQuestionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int order,  String type,  String text,  String? imagePath,  List<QuestionOptionModel> options,  double points)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamQuestionModel() when $default != null:
return $default(_that.id,_that.order,_that.type,_that.text,_that.imagePath,_that.options,_that.points);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int order,  String type,  String text,  String? imagePath,  List<QuestionOptionModel> options,  double points)  $default,) {final _that = this;
switch (_that) {
case _ExamQuestionModel():
return $default(_that.id,_that.order,_that.type,_that.text,_that.imagePath,_that.options,_that.points);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int order,  String type,  String text,  String? imagePath,  List<QuestionOptionModel> options,  double points)?  $default,) {final _that = this;
switch (_that) {
case _ExamQuestionModel() when $default != null:
return $default(_that.id,_that.order,_that.type,_that.text,_that.imagePath,_that.options,_that.points);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamQuestionModel extends ExamQuestionModel {
  const _ExamQuestionModel({required this.id, this.order = 0, required this.type, required this.text, this.imagePath, final  List<QuestionOptionModel> options = const [], this.points = 1.0}): _options = options,super._();
  factory _ExamQuestionModel.fromJson(Map<String, dynamic> json) => _$ExamQuestionModelFromJson(json);

@override final  String id;
@override@JsonKey() final  int order;
@override final  String type;
@override final  String text;
@override final  String? imagePath;
 final  List<QuestionOptionModel> _options;
@override@JsonKey() List<QuestionOptionModel> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override@JsonKey() final  double points;

/// Create a copy of ExamQuestionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamQuestionModelCopyWith<_ExamQuestionModel> get copyWith => __$ExamQuestionModelCopyWithImpl<_ExamQuestionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamQuestionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamQuestionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.order, order) || other.order == order)&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&const DeepCollectionEquality().equals(other._options, _options)&&(identical(other.points, points) || other.points == points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,order,type,text,imagePath,const DeepCollectionEquality().hash(_options),points);

@override
String toString() {
  return 'ExamQuestionModel(id: $id, order: $order, type: $type, text: $text, imagePath: $imagePath, options: $options, points: $points)';
}


}

/// @nodoc
abstract mixin class _$ExamQuestionModelCopyWith<$Res> implements $ExamQuestionModelCopyWith<$Res> {
  factory _$ExamQuestionModelCopyWith(_ExamQuestionModel value, $Res Function(_ExamQuestionModel) _then) = __$ExamQuestionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, int order, String type, String text, String? imagePath, List<QuestionOptionModel> options, double points
});




}
/// @nodoc
class __$ExamQuestionModelCopyWithImpl<$Res>
    implements _$ExamQuestionModelCopyWith<$Res> {
  __$ExamQuestionModelCopyWithImpl(this._self, this._then);

  final _ExamQuestionModel _self;
  final $Res Function(_ExamQuestionModel) _then;

/// Create a copy of ExamQuestionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? order = null,Object? type = null,Object? text = null,Object? imagePath = freezed,Object? options = null,Object? points = null,}) {
  return _then(_ExamQuestionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<QuestionOptionModel>,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ExamSubmissionModel {

 String get id; String get studentId; String get examId;@JsonKey(fromJson: dateTimeFromJson) DateTime get startedAt; String get status; Map<String, Object?> get answers; double? get autoScore; double? get manualScore; double? get finalScore; Map<String, AnswerReviewModel> get reviews;@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? get submittedAt;@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? get gradedAt; String? get gradedBy;
/// Create a copy of ExamSubmissionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExamSubmissionModelCopyWith<ExamSubmissionModel> get copyWith => _$ExamSubmissionModelCopyWithImpl<ExamSubmissionModel>(this as ExamSubmissionModel, _$identity);

  /// Serializes this ExamSubmissionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamSubmissionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.examId, examId) || other.examId == examId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.answers, answers)&&(identical(other.autoScore, autoScore) || other.autoScore == autoScore)&&(identical(other.manualScore, manualScore) || other.manualScore == manualScore)&&(identical(other.finalScore, finalScore) || other.finalScore == finalScore)&&const DeepCollectionEquality().equals(other.reviews, reviews)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.gradedAt, gradedAt) || other.gradedAt == gradedAt)&&(identical(other.gradedBy, gradedBy) || other.gradedBy == gradedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,studentId,examId,startedAt,status,const DeepCollectionEquality().hash(answers),autoScore,manualScore,finalScore,const DeepCollectionEquality().hash(reviews),submittedAt,gradedAt,gradedBy);

@override
String toString() {
  return 'ExamSubmissionModel(id: $id, studentId: $studentId, examId: $examId, startedAt: $startedAt, status: $status, answers: $answers, autoScore: $autoScore, manualScore: $manualScore, finalScore: $finalScore, reviews: $reviews, submittedAt: $submittedAt, gradedAt: $gradedAt, gradedBy: $gradedBy)';
}


}

/// @nodoc
abstract mixin class $ExamSubmissionModelCopyWith<$Res>  {
  factory $ExamSubmissionModelCopyWith(ExamSubmissionModel value, $Res Function(ExamSubmissionModel) _then) = _$ExamSubmissionModelCopyWithImpl;
@useResult
$Res call({
 String id, String studentId, String examId,@JsonKey(fromJson: dateTimeFromJson) DateTime startedAt, String status, Map<String, Object?> answers, double? autoScore, double? manualScore, double? finalScore, Map<String, AnswerReviewModel> reviews,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? submittedAt,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? gradedAt, String? gradedBy
});




}
/// @nodoc
class _$ExamSubmissionModelCopyWithImpl<$Res>
    implements $ExamSubmissionModelCopyWith<$Res> {
  _$ExamSubmissionModelCopyWithImpl(this._self, this._then);

  final ExamSubmissionModel _self;
  final $Res Function(ExamSubmissionModel) _then;

/// Create a copy of ExamSubmissionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? studentId = null,Object? examId = null,Object? startedAt = null,Object? status = null,Object? answers = null,Object? autoScore = freezed,Object? manualScore = freezed,Object? finalScore = freezed,Object? reviews = null,Object? submittedAt = freezed,Object? gradedAt = freezed,Object? gradedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,examId: null == examId ? _self.examId : examId // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,autoScore: freezed == autoScore ? _self.autoScore : autoScore // ignore: cast_nullable_to_non_nullable
as double?,manualScore: freezed == manualScore ? _self.manualScore : manualScore // ignore: cast_nullable_to_non_nullable
as double?,finalScore: freezed == finalScore ? _self.finalScore : finalScore // ignore: cast_nullable_to_non_nullable
as double?,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as Map<String, AnswerReviewModel>,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,gradedAt: freezed == gradedAt ? _self.gradedAt : gradedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,gradedBy: freezed == gradedBy ? _self.gradedBy : gradedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExamSubmissionModel].
extension ExamSubmissionModelPatterns on ExamSubmissionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExamSubmissionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExamSubmissionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExamSubmissionModel value)  $default,){
final _that = this;
switch (_that) {
case _ExamSubmissionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExamSubmissionModel value)?  $default,){
final _that = this;
switch (_that) {
case _ExamSubmissionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String studentId,  String examId, @JsonKey(fromJson: dateTimeFromJson)  DateTime startedAt,  String status,  Map<String, Object?> answers,  double? autoScore,  double? manualScore,  double? finalScore,  Map<String, AnswerReviewModel> reviews, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? submittedAt, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? gradedAt,  String? gradedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExamSubmissionModel() when $default != null:
return $default(_that.id,_that.studentId,_that.examId,_that.startedAt,_that.status,_that.answers,_that.autoScore,_that.manualScore,_that.finalScore,_that.reviews,_that.submittedAt,_that.gradedAt,_that.gradedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String studentId,  String examId, @JsonKey(fromJson: dateTimeFromJson)  DateTime startedAt,  String status,  Map<String, Object?> answers,  double? autoScore,  double? manualScore,  double? finalScore,  Map<String, AnswerReviewModel> reviews, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? submittedAt, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? gradedAt,  String? gradedBy)  $default,) {final _that = this;
switch (_that) {
case _ExamSubmissionModel():
return $default(_that.id,_that.studentId,_that.examId,_that.startedAt,_that.status,_that.answers,_that.autoScore,_that.manualScore,_that.finalScore,_that.reviews,_that.submittedAt,_that.gradedAt,_that.gradedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String studentId,  String examId, @JsonKey(fromJson: dateTimeFromJson)  DateTime startedAt,  String status,  Map<String, Object?> answers,  double? autoScore,  double? manualScore,  double? finalScore,  Map<String, AnswerReviewModel> reviews, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? submittedAt, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? gradedAt,  String? gradedBy)?  $default,) {final _that = this;
switch (_that) {
case _ExamSubmissionModel() when $default != null:
return $default(_that.id,_that.studentId,_that.examId,_that.startedAt,_that.status,_that.answers,_that.autoScore,_that.manualScore,_that.finalScore,_that.reviews,_that.submittedAt,_that.gradedAt,_that.gradedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExamSubmissionModel extends ExamSubmissionModel {
  const _ExamSubmissionModel({required this.id, required this.studentId, required this.examId, @JsonKey(fromJson: dateTimeFromJson) required this.startedAt, required this.status, final  Map<String, Object?> answers = const {}, this.autoScore, this.manualScore, this.finalScore, final  Map<String, AnswerReviewModel> reviews = const {}, @JsonKey(fromJson: nullableDateTimeFromJson) this.submittedAt, @JsonKey(fromJson: nullableDateTimeFromJson) this.gradedAt, this.gradedBy}): _answers = answers,_reviews = reviews,super._();
  factory _ExamSubmissionModel.fromJson(Map<String, dynamic> json) => _$ExamSubmissionModelFromJson(json);

@override final  String id;
@override final  String studentId;
@override final  String examId;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime startedAt;
@override final  String status;
 final  Map<String, Object?> _answers;
@override@JsonKey() Map<String, Object?> get answers {
  if (_answers is EqualUnmodifiableMapView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_answers);
}

@override final  double? autoScore;
@override final  double? manualScore;
@override final  double? finalScore;
 final  Map<String, AnswerReviewModel> _reviews;
@override@JsonKey() Map<String, AnswerReviewModel> get reviews {
  if (_reviews is EqualUnmodifiableMapView) return _reviews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_reviews);
}

@override@JsonKey(fromJson: nullableDateTimeFromJson) final  DateTime? submittedAt;
@override@JsonKey(fromJson: nullableDateTimeFromJson) final  DateTime? gradedAt;
@override final  String? gradedBy;

/// Create a copy of ExamSubmissionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExamSubmissionModelCopyWith<_ExamSubmissionModel> get copyWith => __$ExamSubmissionModelCopyWithImpl<_ExamSubmissionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExamSubmissionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExamSubmissionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.examId, examId) || other.examId == examId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._answers, _answers)&&(identical(other.autoScore, autoScore) || other.autoScore == autoScore)&&(identical(other.manualScore, manualScore) || other.manualScore == manualScore)&&(identical(other.finalScore, finalScore) || other.finalScore == finalScore)&&const DeepCollectionEquality().equals(other._reviews, _reviews)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.gradedAt, gradedAt) || other.gradedAt == gradedAt)&&(identical(other.gradedBy, gradedBy) || other.gradedBy == gradedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,studentId,examId,startedAt,status,const DeepCollectionEquality().hash(_answers),autoScore,manualScore,finalScore,const DeepCollectionEquality().hash(_reviews),submittedAt,gradedAt,gradedBy);

@override
String toString() {
  return 'ExamSubmissionModel(id: $id, studentId: $studentId, examId: $examId, startedAt: $startedAt, status: $status, answers: $answers, autoScore: $autoScore, manualScore: $manualScore, finalScore: $finalScore, reviews: $reviews, submittedAt: $submittedAt, gradedAt: $gradedAt, gradedBy: $gradedBy)';
}


}

/// @nodoc
abstract mixin class _$ExamSubmissionModelCopyWith<$Res> implements $ExamSubmissionModelCopyWith<$Res> {
  factory _$ExamSubmissionModelCopyWith(_ExamSubmissionModel value, $Res Function(_ExamSubmissionModel) _then) = __$ExamSubmissionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String studentId, String examId,@JsonKey(fromJson: dateTimeFromJson) DateTime startedAt, String status, Map<String, Object?> answers, double? autoScore, double? manualScore, double? finalScore, Map<String, AnswerReviewModel> reviews,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? submittedAt,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? gradedAt, String? gradedBy
});




}
/// @nodoc
class __$ExamSubmissionModelCopyWithImpl<$Res>
    implements _$ExamSubmissionModelCopyWith<$Res> {
  __$ExamSubmissionModelCopyWithImpl(this._self, this._then);

  final _ExamSubmissionModel _self;
  final $Res Function(_ExamSubmissionModel) _then;

/// Create a copy of ExamSubmissionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? studentId = null,Object? examId = null,Object? startedAt = null,Object? status = null,Object? answers = null,Object? autoScore = freezed,Object? manualScore = freezed,Object? finalScore = freezed,Object? reviews = null,Object? submittedAt = freezed,Object? gradedAt = freezed,Object? gradedBy = freezed,}) {
  return _then(_ExamSubmissionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,examId: null == examId ? _self.examId : examId // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,autoScore: freezed == autoScore ? _self.autoScore : autoScore // ignore: cast_nullable_to_non_nullable
as double?,manualScore: freezed == manualScore ? _self.manualScore : manualScore // ignore: cast_nullable_to_non_nullable
as double?,finalScore: freezed == finalScore ? _self.finalScore : finalScore // ignore: cast_nullable_to_non_nullable
as double?,reviews: null == reviews ? _self._reviews : reviews // ignore: cast_nullable_to_non_nullable
as Map<String, AnswerReviewModel>,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,gradedAt: freezed == gradedAt ? _self.gradedAt : gradedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,gradedBy: freezed == gradedBy ? _self.gradedBy : gradedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
