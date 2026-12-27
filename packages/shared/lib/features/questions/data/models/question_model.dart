import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firestore_parsers.dart';
import '../../domain/entities/question.dart';

part 'question_model.freezed.dart';
part 'question_model.g.dart';

@freezed
abstract class QuestionOptionModel with _$QuestionOptionModel {
  const QuestionOptionModel._();

  const factory QuestionOptionModel({
    required String id,
    required String text,
  }) = _QuestionOptionModel;

  factory QuestionOptionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionOptionModelFromJson(json);

  QuestionOption toDomain() => QuestionOption(id: id, text: text);
}

@freezed
abstract class QuestionModel with _$QuestionModel {
  const QuestionModel._();

  const factory QuestionModel({
    required String id,
    required String type,
    required String text,
    String? imagePath,
    @Default([]) List<QuestionOptionModel> options,
    Object? answer,
    @Default('') String explanation,
    @Default(1.0) double points,
    @Default([]) List<String> tags,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime createdAt,
    @Default('') String createdBy,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime updatedAt,
  }) = _QuestionModel;

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);

  BankQuestion toDomain() => BankQuestion(
        id: id,
        type: switch (type) {
          'mcq' => QuestionType.mcq,
          'truefalse' => QuestionType.truefalse,
          _ => QuestionType.open,
        },
        text: text,
        imagePath: imagePath,
        options: options.map((o) => o.toDomain()).toList(),
        answer: answer,
        explanation: explanation,
        points: points,
        tags: tags,
        createdAt: createdAt,
        createdBy: createdBy,
        updatedAt: updatedAt,
      );
}

