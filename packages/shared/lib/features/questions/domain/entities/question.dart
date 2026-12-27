/// Question types supported by bank, homework, revision, and exams.
enum QuestionType { mcq, truefalse, open }

/// Option stored by stable `id` (never indexed by array position).
class QuestionOption {
  const QuestionOption({required this.id, required this.text});

  final String id;
  final String text;
}

/// Pure Dart question bank entity (`questions/{id}`).
class BankQuestion {
  const BankQuestion({
    required this.id,
    required this.type,
    required this.text,
    required this.answer,
    required this.points,
    required this.createdAt,
    required this.createdBy,
    required this.updatedAt,
    this.imagePath,
    this.options = const [],
    this.explanation = '',
    this.tags = const [],
  });

  final String id;
  final QuestionType type;
  final String text;
  final String? imagePath;
  final List<QuestionOption> options;
  final Object? answer;
  final String explanation;
  final double points;
  final List<String> tags;
  final DateTime createdAt;
  final String createdBy;
  final DateTime updatedAt;
}

/// Row-level validation error reported before importing CSV/Excel questions.
class QuestionImportError {
  const QuestionImportError({required this.rowNumber, required this.message});

  final int rowNumber;
  final String message;
}

class QuestionImportReport {
  const QuestionImportReport({
    required this.validQuestions,
    required this.errors,
  });

  final List<BankQuestion> validQuestions;
  final List<QuestionImportError> errors;
}

