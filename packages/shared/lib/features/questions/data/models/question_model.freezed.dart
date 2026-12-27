// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuestionOptionModel {

 String get id; String get text;
/// Create a copy of QuestionOptionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionOptionModelCopyWith<QuestionOptionModel> get copyWith => _$QuestionOptionModelCopyWithImpl<QuestionOptionModel>(this as QuestionOptionModel, _$identity);

  /// Serializes this QuestionOptionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionOptionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,text);

@override
String toString() {
  return 'QuestionOptionModel(id: $id, text: $text)';
}


}

/// @nodoc
abstract mixin class $QuestionOptionModelCopyWith<$Res>  {
  factory $QuestionOptionModelCopyWith(QuestionOptionModel value, $Res Function(QuestionOptionModel) _then) = _$QuestionOptionModelCopyWithImpl;
@useResult
$Res call({
 String id, String text
});




}
/// @nodoc
class _$QuestionOptionModelCopyWithImpl<$Res>
    implements $QuestionOptionModelCopyWith<$Res> {
  _$QuestionOptionModelCopyWithImpl(this._self, this._then);

  final QuestionOptionModel _self;
  final $Res Function(QuestionOptionModel) _then;

/// Create a copy of QuestionOptionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionOptionModel].
extension QuestionOptionModelPatterns on QuestionOptionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionOptionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionOptionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionOptionModel value)  $default,){
final _that = this;
switch (_that) {
case _QuestionOptionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionOptionModel value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionOptionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionOptionModel() when $default != null:
return $default(_that.id,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String text)  $default,) {final _that = this;
switch (_that) {
case _QuestionOptionModel():
return $default(_that.id,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String text)?  $default,) {final _that = this;
switch (_that) {
case _QuestionOptionModel() when $default != null:
return $default(_that.id,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionOptionModel extends QuestionOptionModel {
  const _QuestionOptionModel({required this.id, required this.text}): super._();
  factory _QuestionOptionModel.fromJson(Map<String, dynamic> json) => _$QuestionOptionModelFromJson(json);

@override final  String id;
@override final  String text;

/// Create a copy of QuestionOptionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionOptionModelCopyWith<_QuestionOptionModel> get copyWith => __$QuestionOptionModelCopyWithImpl<_QuestionOptionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionOptionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionOptionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,text);

@override
String toString() {
  return 'QuestionOptionModel(id: $id, text: $text)';
}


}

/// @nodoc
abstract mixin class _$QuestionOptionModelCopyWith<$Res> implements $QuestionOptionModelCopyWith<$Res> {
  factory _$QuestionOptionModelCopyWith(_QuestionOptionModel value, $Res Function(_QuestionOptionModel) _then) = __$QuestionOptionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String text
});




}
/// @nodoc
class __$QuestionOptionModelCopyWithImpl<$Res>
    implements _$QuestionOptionModelCopyWith<$Res> {
  __$QuestionOptionModelCopyWithImpl(this._self, this._then);

  final _QuestionOptionModel _self;
  final $Res Function(_QuestionOptionModel) _then;

/// Create a copy of QuestionOptionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,}) {
  return _then(_QuestionOptionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$QuestionModel {

 String get id; String get type; String get text; String? get imagePath; List<QuestionOptionModel> get options; Object? get answer; String get explanation; double get points; List<String> get tags;@JsonKey(fromJson: dateTimeFromJson) DateTime get createdAt; String get createdBy;@JsonKey(fromJson: dateTimeFromJson) DateTime get updatedAt;
/// Create a copy of QuestionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionModelCopyWith<QuestionModel> get copyWith => _$QuestionModelCopyWithImpl<QuestionModel>(this as QuestionModel, _$identity);

  /// Serializes this QuestionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&const DeepCollectionEquality().equals(other.options, options)&&const DeepCollectionEquality().equals(other.answer, answer)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.points, points) || other.points == points)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,text,imagePath,const DeepCollectionEquality().hash(options),const DeepCollectionEquality().hash(answer),explanation,points,const DeepCollectionEquality().hash(tags),createdAt,createdBy,updatedAt);

@override
String toString() {
  return 'QuestionModel(id: $id, type: $type, text: $text, imagePath: $imagePath, options: $options, answer: $answer, explanation: $explanation, points: $points, tags: $tags, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $QuestionModelCopyWith<$Res>  {
  factory $QuestionModelCopyWith(QuestionModel value, $Res Function(QuestionModel) _then) = _$QuestionModelCopyWithImpl;
@useResult
$Res call({
 String id, String type, String text, String? imagePath, List<QuestionOptionModel> options, Object? answer, String explanation, double points, List<String> tags,@JsonKey(fromJson: dateTimeFromJson) DateTime createdAt, String createdBy,@JsonKey(fromJson: dateTimeFromJson) DateTime updatedAt
});




}
/// @nodoc
class _$QuestionModelCopyWithImpl<$Res>
    implements $QuestionModelCopyWith<$Res> {
  _$QuestionModelCopyWithImpl(this._self, this._then);

  final QuestionModel _self;
  final $Res Function(QuestionModel) _then;

/// Create a copy of QuestionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? text = null,Object? imagePath = freezed,Object? options = null,Object? answer = freezed,Object? explanation = null,Object? points = null,Object? tags = null,Object? createdAt = null,Object? createdBy = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<QuestionOptionModel>,answer: freezed == answer ? _self.answer : answer ,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as double,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [QuestionModel].
extension QuestionModelPatterns on QuestionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuestionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuestionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuestionModel value)  $default,){
final _that = this;
switch (_that) {
case _QuestionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuestionModel value)?  $default,){
final _that = this;
switch (_that) {
case _QuestionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  String text,  String? imagePath,  List<QuestionOptionModel> options,  Object? answer,  String explanation,  double points,  List<String> tags, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt,  String createdBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuestionModel() when $default != null:
return $default(_that.id,_that.type,_that.text,_that.imagePath,_that.options,_that.answer,_that.explanation,_that.points,_that.tags,_that.createdAt,_that.createdBy,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  String text,  String? imagePath,  List<QuestionOptionModel> options,  Object? answer,  String explanation,  double points,  List<String> tags, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt,  String createdBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _QuestionModel():
return $default(_that.id,_that.type,_that.text,_that.imagePath,_that.options,_that.answer,_that.explanation,_that.points,_that.tags,_that.createdAt,_that.createdBy,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  String text,  String? imagePath,  List<QuestionOptionModel> options,  Object? answer,  String explanation,  double points,  List<String> tags, @JsonKey(fromJson: dateTimeFromJson)  DateTime createdAt,  String createdBy, @JsonKey(fromJson: dateTimeFromJson)  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _QuestionModel() when $default != null:
return $default(_that.id,_that.type,_that.text,_that.imagePath,_that.options,_that.answer,_that.explanation,_that.points,_that.tags,_that.createdAt,_that.createdBy,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuestionModel extends QuestionModel {
  const _QuestionModel({required this.id, required this.type, required this.text, this.imagePath, final  List<QuestionOptionModel> options = const [], this.answer, this.explanation = '', this.points = 1.0, final  List<String> tags = const [], @JsonKey(fromJson: dateTimeFromJson) required this.createdAt, this.createdBy = '', @JsonKey(fromJson: dateTimeFromJson) required this.updatedAt}): _options = options,_tags = tags,super._();
  factory _QuestionModel.fromJson(Map<String, dynamic> json) => _$QuestionModelFromJson(json);

@override final  String id;
@override final  String type;
@override final  String text;
@override final  String? imagePath;
 final  List<QuestionOptionModel> _options;
@override@JsonKey() List<QuestionOptionModel> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override final  Object? answer;
@override@JsonKey() final  String explanation;
@override@JsonKey() final  double points;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime createdAt;
@override@JsonKey() final  String createdBy;
@override@JsonKey(fromJson: dateTimeFromJson) final  DateTime updatedAt;

/// Create a copy of QuestionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuestionModelCopyWith<_QuestionModel> get copyWith => __$QuestionModelCopyWithImpl<_QuestionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuestionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuestionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&const DeepCollectionEquality().equals(other._options, _options)&&const DeepCollectionEquality().equals(other.answer, answer)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.points, points) || other.points == points)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,text,imagePath,const DeepCollectionEquality().hash(_options),const DeepCollectionEquality().hash(answer),explanation,points,const DeepCollectionEquality().hash(_tags),createdAt,createdBy,updatedAt);

@override
String toString() {
  return 'QuestionModel(id: $id, type: $type, text: $text, imagePath: $imagePath, options: $options, answer: $answer, explanation: $explanation, points: $points, tags: $tags, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$QuestionModelCopyWith<$Res> implements $QuestionModelCopyWith<$Res> {
  factory _$QuestionModelCopyWith(_QuestionModel value, $Res Function(_QuestionModel) _then) = __$QuestionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, String text, String? imagePath, List<QuestionOptionModel> options, Object? answer, String explanation, double points, List<String> tags,@JsonKey(fromJson: dateTimeFromJson) DateTime createdAt, String createdBy,@JsonKey(fromJson: dateTimeFromJson) DateTime updatedAt
});




}
/// @nodoc
class __$QuestionModelCopyWithImpl<$Res>
    implements _$QuestionModelCopyWith<$Res> {
  __$QuestionModelCopyWithImpl(this._self, this._then);

  final _QuestionModel _self;
  final $Res Function(_QuestionModel) _then;

/// Create a copy of QuestionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? text = null,Object? imagePath = freezed,Object? options = null,Object? answer = freezed,Object? explanation = null,Object? points = null,Object? tags = null,Object? createdAt = null,Object? createdBy = null,Object? updatedAt = null,}) {
  return _then(_QuestionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<QuestionOptionModel>,answer: freezed == answer ? _self.answer : answer ,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as double,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
