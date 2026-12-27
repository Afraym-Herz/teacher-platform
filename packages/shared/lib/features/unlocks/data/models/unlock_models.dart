import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/firestore_parsers.dart';
import '../../domain/entities/unlock_entities.dart';

part 'unlock_models.freezed.dart';
part 'unlock_models.g.dart';

@freezed
abstract class UnlockCodeModel with _$UnlockCodeModel {
  const UnlockCodeModel._();

  const factory UnlockCodeModel({
    required String codeHash,
    required String targetId,
    required String status,
    required String batchId,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime createdAt,
    String? usedBy,
    @JsonKey(fromJson: nullableDateTimeFromJson) DateTime? usedAt,
  }) = _UnlockCodeModel;

  factory UnlockCodeModel.fromJson(Map<String, dynamic> json) =>
      _$UnlockCodeModelFromJson(json);

  UnlockCode toDomain() => UnlockCode(
        codeHash: codeHash,
        targetId: targetId,
        status: switch (status) {
          FirebaseConstants.codeUsed => UnlockCodeStatus.used,
          FirebaseConstants.codeRevoked => UnlockCodeStatus.revoked,
          _ => UnlockCodeStatus.unused,
        },
        batchId: batchId,
        createdAt: createdAt,
        usedBy: usedBy,
        usedAt: usedAt,
      );
}

@freezed
abstract class CodeBatchModel with _$CodeBatchModel {
  const CodeBatchModel._();

  const factory CodeBatchModel({
    required String id,
    required String targetId,
    required int count,
    String? note,
    required String createdBy,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime createdAt,
    @JsonKey(fromJson: nullableDateTimeFromJson) DateTime? revokedAt,
    String? revokedBy,
  }) = _CodeBatchModel;

  factory CodeBatchModel.fromJson(Map<String, dynamic> json) =>
      _$CodeBatchModelFromJson(json);

  CodeBatch toDomain() => CodeBatch(
        id: id,
        targetId: targetId,
        count: count,
        note: note,
        createdBy: createdBy,
        createdAt: createdAt,
        revokedAt: revokedAt,
        revokedBy: revokedBy,
      );
}

@freezed
abstract class LessonUnlockModel with _$LessonUnlockModel {
  const LessonUnlockModel._();

  const factory LessonUnlockModel({
    required String lessonId,
    required String codeId,
    required String source,
    @JsonKey(fromJson: dateTimeFromJson) required DateTime unlockedAt,
  }) = _LessonUnlockModel;

  factory LessonUnlockModel.fromJson(Map<String, dynamic> json) =>
      _$LessonUnlockModelFromJson(json);

  LessonUnlock toDomain() => LessonUnlock(
        lessonId: lessonId,
        codeId: codeId,
        source: source == FirebaseConstants.unlockSourceGrant
            ? UnlockSource.grant
            : UnlockSource.code,
        unlockedAt: unlockedAt,
      );
}

