/// Status stored on `unlockCodes/{sha256}`. Codes never expire.
enum UnlockCodeStatus { unused, used, revoked }

/// Unlock source stored on `users/{uid}/unlocks/{lessonId}`.
enum UnlockSource { code, grant }

/// Pure Dart unlock code metadata (`unlockCodes/{sha256}`). Never holds plaintext.
class UnlockCode {
  const UnlockCode({
    required this.codeHash,
    required this.targetId,
    required this.status,
    required this.batchId,
    required this.createdAt,
    this.usedBy,
    this.usedAt,
  });

  final String codeHash;
  final String targetId;
  final UnlockCodeStatus status;
  final String batchId;
  final DateTime createdAt;
  final String? usedBy;
  final DateTime? usedAt;
}

/// Pure Dart code batch metadata (`codeBatches/{id}`).
class CodeBatch {
  const CodeBatch({
    required this.id,
    required this.targetId,
    required this.count,
    required this.createdBy,
    required this.createdAt,
    this.note,
    this.revokedAt,
    this.revokedBy,
  });

  final String id;
  final String targetId;
  final int count;
  final String? note;
  final String createdBy;
  final DateTime createdAt;
  final DateTime? revokedAt;
  final String? revokedBy;
}

/// Pure Dart student lesson unlock (`users/{uid}/unlocks/{lessonId}`).
class LessonUnlock {
  const LessonUnlock({
    required this.lessonId,
    required this.codeId,
    required this.source,
    required this.unlockedAt,
  });

  final String lessonId;
  final String codeId;
  final UnlockSource source;
  final DateTime unlockedAt;
}

/// Returned once on code generation so staff can export plaintext codes once.
class GeneratedCodeBatch {
  const GeneratedCodeBatch({
    required this.batch,
    required this.plainCodes,
  });

  final CodeBatch batch;
  final List<String> plainCodes;
}

