// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'homework_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeworkModel {

 String get id; String get lessonId; String get title; String get kind;@JsonKey(fromJson: dateTimeFromJson) DateTime get dueAt; bool get showAnswers; double get totalPoints; String get status;@JsonKey(fromJson: dateTimeFromJson) DateTime get createdAt;@JsonKey(fromJson: dateTimeFromJson) DateTime get updatedAt; String get createdBy;@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? get publishedAt;
/// Create a copy of HomeworkModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkModelCopyWith<HomeworkModel> get copyWith => _$HomeworkModelCopyWithImpl<HomeworkModel>(this as HomeworkModel, _$identity);

  /// Serializes this HomeworkModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkModel&&(identical(other.id, id) || other.id == id)&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.title, title) || other.title == title)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt)&&(identical(other.showAnswers, showAnswers) || other.showAnswers == showAnswers)&&(identical(other.totalPoints, totalPoints) || other.totalPoints == totalPoints)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,lessonId,title,kind,dueAt,showAnswers,totalPoints,status,createdAt,updatedAt,createdBy,publishedAt);

@override
String toString() {
  return 'HomeworkModel(id: $id, lessonId: $lessonId, title: $title, kind: $kind, dueAt: $dueAt, showAnswers: $showAnswers, totalPoints: $totalPoints, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, createdBy: $createdBy, publishedAt: $publishedAt)';
}


}

/// @nodoc
abstract mixin class $HomeworkModelCopyWith<$Res>  {
  factory $HomeworkModelCopyWith(HomeworkModel value, $Res Function(HomeworkModel) _then) = _$HomeworkModelCopyWithImpl;
@useResult
$Res call({
 String id, String lessonId, String title, String kind,@JsonKey(fromJson: dateTimeFromJson) DateTime dueAt, bool showAnswers, double totalPoints, String status,@JsonKey(fromJson: dateTimeFromJson) DateTime createdAt,@JsonKey(fromJson: dateTimeFromJson) DateTime updatedAt, String createdBy,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? publishedAt
});




}
/// @nodoc
class _$HomeworkModelCopyWithImpl<$Res>
    implements $HomeworkModelCopyWith<$Res> {
  _$HomeworkModelCopyWithImpl(this._self, this._then);

  final HomeworkModel _self;
  final $Res Function(HomeworkModel) _then;

/// Create a copy of HomeworkModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? lessonId = null,Object? title = null,Object? kind = null,Object? dueAt = null,Object? showAnswers = null,Object? totalPoints = null,Object? status = null,Object? createdAt = null,Object? updatedAt = null,Object? createdBy = null,Object? publishedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,dueAt: null == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime,showAnswers: null == showAnswers ? _self.showAnswers : showAnswers // ignore: cast_nullable_to_non_nullable
as bool,totalPoints: null == totalPoints ? _self.totalPoints : totalPoints // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeworkModel].
extension HomeworkModelPatterns on HomeworkModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String lessonId,  String title,  String kind, @JsonKey(fromJson: dateTimeFromJson)  DateTime dueAt,  bool showAnswers,  double totalPoints,  String status, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt,  String createdBy, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? publishedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkModel() when $default != null:
return $default(_that.id,_that.lessonId,_that.title,_that.kind,_that.dueAt,_that.showAnswers,_that.totalPoints,_that.status,_that.createdAt,_that.updatedAt,_that.createdBy,_that.publishedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String lessonId,  String title,  String kind, @JsonKey(fromJson: dateTimeFromJson)  DateTime dueAt,  bool showAnswers,  double totalPoints,  String status, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt,  String createdBy, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? publishedAt)  $default,) {final _that = this;
switch (_that) {
case _HomeworkModel():
return $default(_that.id,_that.lessonId,_that.title,_that.kind,_that.dueAt,_that.showAnswers,_that.totalPoints,_that.status,_that.createdAt,_that.updatedAt,_that.createdBy,_that.publishedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String lessonId,  String title,  String kind, @JsonKey(fromJson: dateTimeFromJson)  DateTime dueAt,  bool showAnswers,  double totalPoints,  String status, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt,  String createdBy, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? publishedAt)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkModel() when $default != null:
return $default(_that.id,_that.lessonId,_that.title,_that.kind,_that.dueAt,_that.showAnswers,_that.totalPoints,_that.status,_that.createdAt,_that.updatedAt,_that.createdBy,_that.publishedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkModel extends HomeworkModel {
  const _HomeworkModel({required this.id, required this.lessonId, required this.title, required this.kind, @JsonKey(fromJson: dateTimeFromJson) required this.dueAt, this.showAnswers = false, this.totalPoints = 0.0, required this.status, @JsonKey(fromJson: dateTimeFromJson) required this.createdAt, @JsonKey(fromJson: dateTimeFromJson) required this.updatedAt, this.createdBy = '', @JsonKey(fromJson: nullableDateTimeFromJson) this.publishedAt}): super._();
  factory _HomeworkModel.fromJson(Map<String, dynamic> json) => _$HomeworkModelFromJson(json);

@override final  String id;
@override final  String lessonId;
@override final  String title;
@override final  String kind;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime dueAt;
@override@JsonKey() final  bool showAnswers;
@override@JsonKey() final  double totalPoints;
@override final  String status;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime createdAt;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime updatedAt;
@override@JsonKey() final  String createdBy;
@override@JsonKey(fromJson: nullableDateTimeFromJson) final  DateTime? publishedAt;

/// Create a copy of HomeworkModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkModelCopyWith<_HomeworkModel> get copyWith => __$HomeworkModelCopyWithImpl<_HomeworkModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkModel&&(identical(other.id, id) || other.id == id)&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.title, title) || other.title == title)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt)&&(identical(other.showAnswers, showAnswers) || other.showAnswers == showAnswers)&&(identical(other.totalPoints, totalPoints) || other.totalPoints == totalPoints)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,lessonId,title,kind,dueAt,showAnswers,totalPoints,status,createdAt,updatedAt,createdBy,publishedAt);

@override
String toString() {
  return 'HomeworkModel(id: $id, lessonId: $lessonId, title: $title, kind: $kind, dueAt: $dueAt, showAnswers: $showAnswers, totalPoints: $totalPoints, status: $status, createdAt: $createdAt, updatedAt: $updatedAt, createdBy: $createdBy, publishedAt: $publishedAt)';
}


}

/// @nodoc
abstract mixin class _$HomeworkModelCopyWith<$Res> implements $HomeworkModelCopyWith<$Res> {
  factory _$HomeworkModelCopyWith(_HomeworkModel value, $Res Function(_HomeworkModel) _then) = __$HomeworkModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String lessonId, String title, String kind,@JsonKey(fromJson: dateTimeFromJson) DateTime dueAt, bool showAnswers, double totalPoints, String status,@JsonKey(fromJson: dateTimeFromJson) DateTime createdAt,@JsonKey(fromJson: dateTimeFromJson) DateTime updatedAt, String createdBy,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? publishedAt
});




}
/// @nodoc
class __$HomeworkModelCopyWithImpl<$Res>
    implements _$HomeworkModelCopyWith<$Res> {
  __$HomeworkModelCopyWithImpl(this._self, this._then);

  final _HomeworkModel _self;
  final $Res Function(_HomeworkModel) _then;

/// Create a copy of HomeworkModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? lessonId = null,Object? title = null,Object? kind = null,Object? dueAt = null,Object? showAnswers = null,Object? totalPoints = null,Object? status = null,Object? createdAt = null,Object? updatedAt = null,Object? createdBy = null,Object? publishedAt = freezed,}) {
  return _then(_HomeworkModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,dueAt: null == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime,showAnswers: null == showAnswers ? _self.showAnswers : showAnswers // ignore: cast_nullable_to_non_nullable
as bool,totalPoints: null == totalPoints ? _self.totalPoints : totalPoints // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$HomeworkQuestionModel {

 String get id; int get order; String get type; String get text; String? get imagePath; List<QuestionOptionModel> get options; double get points; Object? get answer; String? get explanation;
/// Create a copy of HomeworkQuestionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkQuestionModelCopyWith<HomeworkQuestionModel> get copyWith => _$HomeworkQuestionModelCopyWithImpl<HomeworkQuestionModel>(this as HomeworkQuestionModel, _$identity);

  /// Serializes this HomeworkQuestionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkQuestionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.order, order) || other.order == order)&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&const DeepCollectionEquality().equals(other.options, options)&&(identical(other.points, points) || other.points == points)&&const DeepCollectionEquality().equals(other.answer, answer)&&(identical(other.explanation, explanation) || other.explanation == explanation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,order,type,text,imagePath,const DeepCollectionEquality().hash(options),points,const DeepCollectionEquality().hash(answer),explanation);

@override
String toString() {
  return 'HomeworkQuestionModel(id: $id, order: $order, type: $type, text: $text, imagePath: $imagePath, options: $options, points: $points, answer: $answer, explanation: $explanation)';
}


}

/// @nodoc
abstract mixin class $HomeworkQuestionModelCopyWith<$Res>  {
  factory $HomeworkQuestionModelCopyWith(HomeworkQuestionModel value, $Res Function(HomeworkQuestionModel) _then) = _$HomeworkQuestionModelCopyWithImpl;
@useResult
$Res call({
 String id, int order, String type, String text, String? imagePath, List<QuestionOptionModel> options, double points, Object? answer, String? explanation
});




}
/// @nodoc
class _$HomeworkQuestionModelCopyWithImpl<$Res>
    implements $HomeworkQuestionModelCopyWith<$Res> {
  _$HomeworkQuestionModelCopyWithImpl(this._self, this._then);

  final HomeworkQuestionModel _self;
  final $Res Function(HomeworkQuestionModel) _then;

/// Create a copy of HomeworkQuestionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? order = null,Object? type = null,Object? text = null,Object? imagePath = freezed,Object? options = null,Object? points = null,Object? answer = freezed,Object? explanation = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<QuestionOptionModel>,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as double,answer: freezed == answer ? _self.answer : answer ,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeworkQuestionModel].
extension HomeworkQuestionModelPatterns on HomeworkQuestionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkQuestionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkQuestionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkQuestionModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkQuestionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkQuestionModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkQuestionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int order,  String type,  String text,  String? imagePath,  List<QuestionOptionModel> options,  double points,  Object? answer,  String? explanation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkQuestionModel() when $default != null:
return $default(_that.id,_that.order,_that.type,_that.text,_that.imagePath,_that.options,_that.points,_that.answer,_that.explanation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int order,  String type,  String text,  String? imagePath,  List<QuestionOptionModel> options,  double points,  Object? answer,  String? explanation)  $default,) {final _that = this;
switch (_that) {
case _HomeworkQuestionModel():
return $default(_that.id,_that.order,_that.type,_that.text,_that.imagePath,_that.options,_that.points,_that.answer,_that.explanation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int order,  String type,  String text,  String? imagePath,  List<QuestionOptionModel> options,  double points,  Object? answer,  String? explanation)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkQuestionModel() when $default != null:
return $default(_that.id,_that.order,_that.type,_that.text,_that.imagePath,_that.options,_that.points,_that.answer,_that.explanation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkQuestionModel extends HomeworkQuestionModel {
  const _HomeworkQuestionModel({required this.id, this.order = 0, required this.type, required this.text, this.imagePath, final  List<QuestionOptionModel> options = const [], this.points = 1.0, this.answer, this.explanation}): _options = options,super._();
  factory _HomeworkQuestionModel.fromJson(Map<String, dynamic> json) => _$HomeworkQuestionModelFromJson(json);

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
@override final  Object? answer;
@override final  String? explanation;

/// Create a copy of HomeworkQuestionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkQuestionModelCopyWith<_HomeworkQuestionModel> get copyWith => __$HomeworkQuestionModelCopyWithImpl<_HomeworkQuestionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkQuestionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkQuestionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.order, order) || other.order == order)&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&const DeepCollectionEquality().equals(other._options, _options)&&(identical(other.points, points) || other.points == points)&&const DeepCollectionEquality().equals(other.answer, answer)&&(identical(other.explanation, explanation) || other.explanation == explanation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,order,type,text,imagePath,const DeepCollectionEquality().hash(_options),points,const DeepCollectionEquality().hash(answer),explanation);

@override
String toString() {
  return 'HomeworkQuestionModel(id: $id, order: $order, type: $type, text: $text, imagePath: $imagePath, options: $options, points: $points, answer: $answer, explanation: $explanation)';
}


}

/// @nodoc
abstract mixin class _$HomeworkQuestionModelCopyWith<$Res> implements $HomeworkQuestionModelCopyWith<$Res> {
  factory _$HomeworkQuestionModelCopyWith(_HomeworkQuestionModel value, $Res Function(_HomeworkQuestionModel) _then) = __$HomeworkQuestionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, int order, String type, String text, String? imagePath, List<QuestionOptionModel> options, double points, Object? answer, String? explanation
});




}
/// @nodoc
class __$HomeworkQuestionModelCopyWithImpl<$Res>
    implements _$HomeworkQuestionModelCopyWith<$Res> {
  __$HomeworkQuestionModelCopyWithImpl(this._self, this._then);

  final _HomeworkQuestionModel _self;
  final $Res Function(_HomeworkQuestionModel) _then;

/// Create a copy of HomeworkQuestionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? order = null,Object? type = null,Object? text = null,Object? imagePath = freezed,Object? options = null,Object? points = null,Object? answer = freezed,Object? explanation = freezed,}) {
  return _then(_HomeworkQuestionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<QuestionOptionModel>,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as double,answer: freezed == answer ? _self.answer : answer ,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AnswerReviewModel {

 double get score; String? get comment;@JsonKey(fromJson: dateTimeFromJson) DateTime get reviewedAt; String get reviewedBy;
/// Create a copy of AnswerReviewModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnswerReviewModelCopyWith<AnswerReviewModel> get copyWith => _$AnswerReviewModelCopyWithImpl<AnswerReviewModel>(this as AnswerReviewModel, _$identity);

  /// Serializes this AnswerReviewModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnswerReviewModel&&(identical(other.score, score) || other.score == score)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.reviewedBy, reviewedBy) || other.reviewedBy == reviewedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,score,comment,reviewedAt,reviewedBy);

@override
String toString() {
  return 'AnswerReviewModel(score: $score, comment: $comment, reviewedAt: $reviewedAt, reviewedBy: $reviewedBy)';
}


}

/// @nodoc
abstract mixin class $AnswerReviewModelCopyWith<$Res>  {
  factory $AnswerReviewModelCopyWith(AnswerReviewModel value, $Res Function(AnswerReviewModel) _then) = _$AnswerReviewModelCopyWithImpl;
@useResult
$Res call({
 double score, String? comment,@JsonKey(fromJson: dateTimeFromJson) DateTime reviewedAt, String reviewedBy
});




}
/// @nodoc
class _$AnswerReviewModelCopyWithImpl<$Res>
    implements $AnswerReviewModelCopyWith<$Res> {
  _$AnswerReviewModelCopyWithImpl(this._self, this._then);

  final AnswerReviewModel _self;
  final $Res Function(AnswerReviewModel) _then;

/// Create a copy of AnswerReviewModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? score = null,Object? comment = freezed,Object? reviewedAt = null,Object? reviewedBy = null,}) {
  return _then(_self.copyWith(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: null == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime,reviewedBy: null == reviewedBy ? _self.reviewedBy : reviewedBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AnswerReviewModel].
extension AnswerReviewModelPatterns on AnswerReviewModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnswerReviewModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnswerReviewModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnswerReviewModel value)  $default,){
final _that = this;
switch (_that) {
case _AnswerReviewModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnswerReviewModel value)?  $default,){
final _that = this;
switch (_that) {
case _AnswerReviewModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double score,  String? comment, @JsonKey(fromJson: dateTimeFromJson)  DateTime reviewedAt,  String reviewedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnswerReviewModel() when $default != null:
return $default(_that.score,_that.comment,_that.reviewedAt,_that.reviewedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double score,  String? comment, @JsonKey(fromJson: dateTimeFromJson)  DateTime reviewedAt,  String reviewedBy)  $default,) {final _that = this;
switch (_that) {
case _AnswerReviewModel():
return $default(_that.score,_that.comment,_that.reviewedAt,_that.reviewedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double score,  String? comment, @JsonKey(fromJson: dateTimeFromJson)  DateTime reviewedAt,  String reviewedBy)?  $default,) {final _that = this;
switch (_that) {
case _AnswerReviewModel() when $default != null:
return $default(_that.score,_that.comment,_that.reviewedAt,_that.reviewedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnswerReviewModel extends AnswerReviewModel {
  const _AnswerReviewModel({required this.score, this.comment, @JsonKey(fromJson: dateTimeFromJson) required this.reviewedAt, required this.reviewedBy}): super._();
  factory _AnswerReviewModel.fromJson(Map<String, dynamic> json) => _$AnswerReviewModelFromJson(json);

@override final  double score;
@override final  String? comment;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime reviewedAt;
@override final  String reviewedBy;

/// Create a copy of AnswerReviewModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnswerReviewModelCopyWith<_AnswerReviewModel> get copyWith => __$AnswerReviewModelCopyWithImpl<_AnswerReviewModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnswerReviewModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnswerReviewModel&&(identical(other.score, score) || other.score == score)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.reviewedBy, reviewedBy) || other.reviewedBy == reviewedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,score,comment,reviewedAt,reviewedBy);

@override
String toString() {
  return 'AnswerReviewModel(score: $score, comment: $comment, reviewedAt: $reviewedAt, reviewedBy: $reviewedBy)';
}


}

/// @nodoc
abstract mixin class _$AnswerReviewModelCopyWith<$Res> implements $AnswerReviewModelCopyWith<$Res> {
  factory _$AnswerReviewModelCopyWith(_AnswerReviewModel value, $Res Function(_AnswerReviewModel) _then) = __$AnswerReviewModelCopyWithImpl;
@override @useResult
$Res call({
 double score, String? comment,@JsonKey(fromJson: dateTimeFromJson) DateTime reviewedAt, String reviewedBy
});




}
/// @nodoc
class __$AnswerReviewModelCopyWithImpl<$Res>
    implements _$AnswerReviewModelCopyWith<$Res> {
  __$AnswerReviewModelCopyWithImpl(this._self, this._then);

  final _AnswerReviewModel _self;
  final $Res Function(_AnswerReviewModel) _then;

/// Create a copy of AnswerReviewModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? score = null,Object? comment = freezed,Object? reviewedAt = null,Object? reviewedBy = null,}) {
  return _then(_AnswerReviewModel(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: null == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime,reviewedBy: null == reviewedBy ? _self.reviewedBy : reviewedBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$HomeworkSubmissionModel {

 String get id; String get studentId; String get homeworkId; String get status; Map<String, Object?> get answers; double get autoScore; double? get manualScore; double? get finalScore; bool get scoreVerified; Map<String, AnswerReviewModel> get reviews;@JsonKey(fromJson: dateTimeFromJson) DateTime get submittedAt;@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? get gradedAt; String? get gradedBy;
/// Create a copy of HomeworkSubmissionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeworkSubmissionModelCopyWith<HomeworkSubmissionModel> get copyWith => _$HomeworkSubmissionModelCopyWithImpl<HomeworkSubmissionModel>(this as HomeworkSubmissionModel, _$identity);

  /// Serializes this HomeworkSubmissionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkSubmissionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.homeworkId, homeworkId) || other.homeworkId == homeworkId)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.answers, answers)&&(identical(other.autoScore, autoScore) || other.autoScore == autoScore)&&(identical(other.manualScore, manualScore) || other.manualScore == manualScore)&&(identical(other.finalScore, finalScore) || other.finalScore == finalScore)&&(identical(other.scoreVerified, scoreVerified) || other.scoreVerified == scoreVerified)&&const DeepCollectionEquality().equals(other.reviews, reviews)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.gradedAt, gradedAt) || other.gradedAt == gradedAt)&&(identical(other.gradedBy, gradedBy) || other.gradedBy == gradedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,studentId,homeworkId,status,const DeepCollectionEquality().hash(answers),autoScore,manualScore,finalScore,scoreVerified,const DeepCollectionEquality().hash(reviews),submittedAt,gradedAt,gradedBy);

@override
String toString() {
  return 'HomeworkSubmissionModel(id: $id, studentId: $studentId, homeworkId: $homeworkId, status: $status, answers: $answers, autoScore: $autoScore, manualScore: $manualScore, finalScore: $finalScore, scoreVerified: $scoreVerified, reviews: $reviews, submittedAt: $submittedAt, gradedAt: $gradedAt, gradedBy: $gradedBy)';
}


}

/// @nodoc
abstract mixin class $HomeworkSubmissionModelCopyWith<$Res>  {
  factory $HomeworkSubmissionModelCopyWith(HomeworkSubmissionModel value, $Res Function(HomeworkSubmissionModel) _then) = _$HomeworkSubmissionModelCopyWithImpl;
@useResult
$Res call({
 String id, String studentId, String homeworkId, String status, Map<String, Object?> answers, double autoScore, double? manualScore, double? finalScore, bool scoreVerified, Map<String, AnswerReviewModel> reviews,@JsonKey(fromJson: dateTimeFromJson) DateTime submittedAt,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? gradedAt, String? gradedBy
});




}
/// @nodoc
class _$HomeworkSubmissionModelCopyWithImpl<$Res>
    implements $HomeworkSubmissionModelCopyWith<$Res> {
  _$HomeworkSubmissionModelCopyWithImpl(this._self, this._then);

  final HomeworkSubmissionModel _self;
  final $Res Function(HomeworkSubmissionModel) _then;

/// Create a copy of HomeworkSubmissionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? studentId = null,Object? homeworkId = null,Object? status = null,Object? answers = null,Object? autoScore = null,Object? manualScore = freezed,Object? finalScore = freezed,Object? scoreVerified = null,Object? reviews = null,Object? submittedAt = null,Object? gradedAt = freezed,Object? gradedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,homeworkId: null == homeworkId ? _self.homeworkId : homeworkId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,autoScore: null == autoScore ? _self.autoScore : autoScore // ignore: cast_nullable_to_non_nullable
as double,manualScore: freezed == manualScore ? _self.manualScore : manualScore // ignore: cast_nullable_to_non_nullable
as double?,finalScore: freezed == finalScore ? _self.finalScore : finalScore // ignore: cast_nullable_to_non_nullable
as double?,scoreVerified: null == scoreVerified ? _self.scoreVerified : scoreVerified // ignore: cast_nullable_to_non_nullable
as bool,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as Map<String, AnswerReviewModel>,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime,gradedAt: freezed == gradedAt ? _self.gradedAt : gradedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,gradedBy: freezed == gradedBy ? _self.gradedBy : gradedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeworkSubmissionModel].
extension HomeworkSubmissionModelPatterns on HomeworkSubmissionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeworkSubmissionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeworkSubmissionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeworkSubmissionModel value)  $default,){
final _that = this;
switch (_that) {
case _HomeworkSubmissionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeworkSubmissionModel value)?  $default,){
final _that = this;
switch (_that) {
case _HomeworkSubmissionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String studentId,  String homeworkId,  String status,  Map<String, Object?> answers,  double autoScore,  double? manualScore,  double? finalScore,  bool scoreVerified,  Map<String, AnswerReviewModel> reviews, @JsonKey(fromJson: dateTimeFromJson)  DateTime submittedAt, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? gradedAt,  String? gradedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeworkSubmissionModel() when $default != null:
return $default(_that.id,_that.studentId,_that.homeworkId,_that.status,_that.answers,_that.autoScore,_that.manualScore,_that.finalScore,_that.scoreVerified,_that.reviews,_that.submittedAt,_that.gradedAt,_that.gradedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String studentId,  String homeworkId,  String status,  Map<String, Object?> answers,  double autoScore,  double? manualScore,  double? finalScore,  bool scoreVerified,  Map<String, AnswerReviewModel> reviews, @JsonKey(fromJson: dateTimeFromJson)  DateTime submittedAt, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? gradedAt,  String? gradedBy)  $default,) {final _that = this;
switch (_that) {
case _HomeworkSubmissionModel():
return $default(_that.id,_that.studentId,_that.homeworkId,_that.status,_that.answers,_that.autoScore,_that.manualScore,_that.finalScore,_that.scoreVerified,_that.reviews,_that.submittedAt,_that.gradedAt,_that.gradedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String studentId,  String homeworkId,  String status,  Map<String, Object?> answers,  double autoScore,  double? manualScore,  double? finalScore,  bool scoreVerified,  Map<String, AnswerReviewModel> reviews, @JsonKey(fromJson: dateTimeFromJson)  DateTime submittedAt, @JsonKey(fromJson: nullableDateTimeFromJson)  DateTime? gradedAt,  String? gradedBy)?  $default,) {final _that = this;
switch (_that) {
case _HomeworkSubmissionModel() when $default != null:
return $default(_that.id,_that.studentId,_that.homeworkId,_that.status,_that.answers,_that.autoScore,_that.manualScore,_that.finalScore,_that.scoreVerified,_that.reviews,_that.submittedAt,_that.gradedAt,_that.gradedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeworkSubmissionModel extends HomeworkSubmissionModel {
  const _HomeworkSubmissionModel({required this.id, required this.studentId, required this.homeworkId, required this.status, final  Map<String, Object?> answers = const {}, this.autoScore = 0.0, this.manualScore, this.finalScore, this.scoreVerified = false, final  Map<String, AnswerReviewModel> reviews = const {}, @JsonKey(fromJson: dateTimeFromJson) required this.submittedAt, @JsonKey(fromJson: nullableDateTimeFromJson) this.gradedAt, this.gradedBy}): _answers = answers,_reviews = reviews,super._();
  factory _HomeworkSubmissionModel.fromJson(Map<String, dynamic> json) => _$HomeworkSubmissionModelFromJson(json);

@override final  String id;
@override final  String studentId;
@override final  String homeworkId;
@override final  String status;
 final  Map<String, Object?> _answers;
@override@JsonKey() Map<String, Object?> get answers {
  if (_answers is EqualUnmodifiableMapView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_answers);
}

@override@JsonKey() final  double autoScore;
@override final  double? manualScore;
@override final  double? finalScore;
@override@JsonKey() final  bool scoreVerified;
 final  Map<String, AnswerReviewModel> _reviews;
@override@JsonKey() Map<String, AnswerReviewModel> get reviews {
  if (_reviews is EqualUnmodifiableMapView) return _reviews;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_reviews);
}

@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime submittedAt;
@override@JsonKey(fromJson: nullableDateTimeFromJson) final  DateTime? gradedAt;
@override final  String? gradedBy;

/// Create a copy of HomeworkSubmissionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeworkSubmissionModelCopyWith<_HomeworkSubmissionModel> get copyWith => __$HomeworkSubmissionModelCopyWithImpl<_HomeworkSubmissionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeworkSubmissionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeworkSubmissionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.homeworkId, homeworkId) || other.homeworkId == homeworkId)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._answers, _answers)&&(identical(other.autoScore, autoScore) || other.autoScore == autoScore)&&(identical(other.manualScore, manualScore) || other.manualScore == manualScore)&&(identical(other.finalScore, finalScore) || other.finalScore == finalScore)&&(identical(other.scoreVerified, scoreVerified) || other.scoreVerified == scoreVerified)&&const DeepCollectionEquality().equals(other._reviews, _reviews)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.gradedAt, gradedAt) || other.gradedAt == gradedAt)&&(identical(other.gradedBy, gradedBy) || other.gradedBy == gradedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,studentId,homeworkId,status,const DeepCollectionEquality().hash(_answers),autoScore,manualScore,finalScore,scoreVerified,const DeepCollectionEquality().hash(_reviews),submittedAt,gradedAt,gradedBy);

@override
String toString() {
  return 'HomeworkSubmissionModel(id: $id, studentId: $studentId, homeworkId: $homeworkId, status: $status, answers: $answers, autoScore: $autoScore, manualScore: $manualScore, finalScore: $finalScore, scoreVerified: $scoreVerified, reviews: $reviews, submittedAt: $submittedAt, gradedAt: $gradedAt, gradedBy: $gradedBy)';
}


}

/// @nodoc
abstract mixin class _$HomeworkSubmissionModelCopyWith<$Res> implements $HomeworkSubmissionModelCopyWith<$Res> {
  factory _$HomeworkSubmissionModelCopyWith(_HomeworkSubmissionModel value, $Res Function(_HomeworkSubmissionModel) _then) = __$HomeworkSubmissionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String studentId, String homeworkId, String status, Map<String, Object?> answers, double autoScore, double? manualScore, double? finalScore, bool scoreVerified, Map<String, AnswerReviewModel> reviews,@JsonKey(fromJson: dateTimeFromJson) DateTime submittedAt,@JsonKey(fromJson: nullableDateTimeFromJson) DateTime? gradedAt, String? gradedBy
});




}
/// @nodoc
class __$HomeworkSubmissionModelCopyWithImpl<$Res>
    implements _$HomeworkSubmissionModelCopyWith<$Res> {
  __$HomeworkSubmissionModelCopyWithImpl(this._self, this._then);

  final _HomeworkSubmissionModel _self;
  final $Res Function(_HomeworkSubmissionModel) _then;

/// Create a copy of HomeworkSubmissionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? studentId = null,Object? homeworkId = null,Object? status = null,Object? answers = null,Object? autoScore = null,Object? manualScore = freezed,Object? finalScore = freezed,Object? scoreVerified = null,Object? reviews = null,Object? submittedAt = null,Object? gradedAt = freezed,Object? gradedBy = freezed,}) {
  return _then(_HomeworkSubmissionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,homeworkId: null == homeworkId ? _self.homeworkId : homeworkId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,autoScore: null == autoScore ? _self.autoScore : autoScore // ignore: cast_nullable_to_non_nullable
as double,manualScore: freezed == manualScore ? _self.manualScore : manualScore // ignore: cast_nullable_to_non_nullable
as double?,finalScore: freezed == finalScore ? _self.finalScore : finalScore // ignore: cast_nullable_to_non_nullable
as double?,scoreVerified: null == scoreVerified ? _self.scoreVerified : scoreVerified // ignore: cast_nullable_to_non_nullable
as bool,reviews: null == reviews ? _self._reviews : reviews // ignore: cast_nullable_to_non_nullable
as Map<String, AnswerReviewModel>,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime,gradedAt: freezed == gradedAt ? _self.gradedAt : gradedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,gradedBy: freezed == gradedBy ? _self.gradedBy : gradedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StudentDeadlineModel {

 String get homeworkId;@JsonKey(fromJson: dateTimeFromJson) DateTime get dueAt; String get extendedBy;@JsonKey(fromJson: dateTimeFromJson) DateTime get extendedAt;
/// Create a copy of StudentDeadlineModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentDeadlineModelCopyWith<StudentDeadlineModel> get copyWith => _$StudentDeadlineModelCopyWithImpl<StudentDeadlineModel>(this as StudentDeadlineModel, _$identity);

  /// Serializes this StudentDeadlineModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentDeadlineModel&&(identical(other.homeworkId, homeworkId) || other.homeworkId == homeworkId)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt)&&(identical(other.extendedBy, extendedBy) || other.extendedBy == extendedBy)&&(identical(other.extendedAt, extendedAt) || other.extendedAt == extendedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,homeworkId,dueAt,extendedBy,extendedAt);

@override
String toString() {
  return 'StudentDeadlineModel(homeworkId: $homeworkId, dueAt: $dueAt, extendedBy: $extendedBy, extendedAt: $extendedAt)';
}


}

/// @nodoc
abstract mixin class $StudentDeadlineModelCopyWith<$Res>  {
  factory $StudentDeadlineModelCopyWith(StudentDeadlineModel value, $Res Function(StudentDeadlineModel) _then) = _$StudentDeadlineModelCopyWithImpl;
@useResult
$Res call({
 String homeworkId,@JsonKey(fromJson: dateTimeFromJson) DateTime dueAt, String extendedBy,@JsonKey(fromJson: dateTimeFromJson) DateTime extendedAt
});




}
/// @nodoc
class _$StudentDeadlineModelCopyWithImpl<$Res>
    implements $StudentDeadlineModelCopyWith<$Res> {
  _$StudentDeadlineModelCopyWithImpl(this._self, this._then);

  final StudentDeadlineModel _self;
  final $Res Function(StudentDeadlineModel) _then;

/// Create a copy of StudentDeadlineModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? homeworkId = null,Object? dueAt = null,Object? extendedBy = null,Object? extendedAt = null,}) {
  return _then(_self.copyWith(
homeworkId: null == homeworkId ? _self.homeworkId : homeworkId // ignore: cast_nullable_to_non_nullable
as String,dueAt: null == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime,extendedBy: null == extendedBy ? _self.extendedBy : extendedBy // ignore: cast_nullable_to_non_nullable
as String,extendedAt: null == extendedAt ? _self.extendedAt : extendedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentDeadlineModel].
extension StudentDeadlineModelPatterns on StudentDeadlineModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentDeadlineModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentDeadlineModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentDeadlineModel value)  $default,){
final _that = this;
switch (_that) {
case _StudentDeadlineModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentDeadlineModel value)?  $default,){
final _that = this;
switch (_that) {
case _StudentDeadlineModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String homeworkId, @JsonKey(fromJson: dateTimeFromJson)  DateTime dueAt,  String extendedBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime extendedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentDeadlineModel() when $default != null:
return $default(_that.homeworkId,_that.dueAt,_that.extendedBy,_that.extendedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String homeworkId, @JsonKey(fromJson: dateTimeFromJson)  DateTime dueAt,  String extendedBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime extendedAt)  $default,) {final _that = this;
switch (_that) {
case _StudentDeadlineModel():
return $default(_that.homeworkId,_that.dueAt,_that.extendedBy,_that.extendedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String homeworkId, @JsonKey(fromJson: dateTimeFromJson)  DateTime dueAt,  String extendedBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime extendedAt)?  $default,) {final _that = this;
switch (_that) {
case _StudentDeadlineModel() when $default != null:
return $default(_that.homeworkId,_that.dueAt,_that.extendedBy,_that.extendedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentDeadlineModel extends StudentDeadlineModel {
  const _StudentDeadlineModel({required this.homeworkId, @JsonKey(fromJson: dateTimeFromJson) required this.dueAt, required this.extendedBy, @JsonKey(fromJson: dateTimeFromJson) required this.extendedAt}): super._();
  factory _StudentDeadlineModel.fromJson(Map<String, dynamic> json) => _$StudentDeadlineModelFromJson(json);

@override final  String homeworkId;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime dueAt;
@override final  String extendedBy;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime extendedAt;

/// Create a copy of StudentDeadlineModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentDeadlineModelCopyWith<_StudentDeadlineModel> get copyWith => __$StudentDeadlineModelCopyWithImpl<_StudentDeadlineModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentDeadlineModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentDeadlineModel&&(identical(other.homeworkId, homeworkId) || other.homeworkId == homeworkId)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt)&&(identical(other.extendedBy, extendedBy) || other.extendedBy == extendedBy)&&(identical(other.extendedAt, extendedAt) || other.extendedAt == extendedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,homeworkId,dueAt,extendedBy,extendedAt);

@override
String toString() {
  return 'StudentDeadlineModel(homeworkId: $homeworkId, dueAt: $dueAt, extendedBy: $extendedBy, extendedAt: $extendedAt)';
}


}

/// @nodoc
abstract mixin class _$StudentDeadlineModelCopyWith<$Res> implements $StudentDeadlineModelCopyWith<$Res> {
  factory _$StudentDeadlineModelCopyWith(_StudentDeadlineModel value, $Res Function(_StudentDeadlineModel) _then) = __$StudentDeadlineModelCopyWithImpl;
@override @useResult
$Res call({
 String homeworkId,@JsonKey(fromJson: dateTimeFromJson) DateTime dueAt, String extendedBy,@JsonKey(fromJson: dateTimeFromJson) DateTime extendedAt
});




}
/// @nodoc
class __$StudentDeadlineModelCopyWithImpl<$Res>
    implements _$StudentDeadlineModelCopyWith<$Res> {
  __$StudentDeadlineModelCopyWithImpl(this._self, this._then);

  final _StudentDeadlineModel _self;
  final $Res Function(_StudentDeadlineModel) _then;

/// Create a copy of StudentDeadlineModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? homeworkId = null,Object? dueAt = null,Object? extendedBy = null,Object? extendedAt = null,}) {
  return _then(_StudentDeadlineModel(
homeworkId: null == homeworkId ? _self.homeworkId : homeworkId // ignore: cast_nullable_to_non_nullable
as String,dueAt: null == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime,extendedBy: null == extendedBy ? _self.extendedBy : extendedBy // ignore: cast_nullable_to_non_nullable
as String,extendedAt: null == extendedAt ? _self.extendedAt : extendedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
