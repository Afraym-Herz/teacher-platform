import '../../../../core/services/csv_export_service.dart';
import '../entities/question.dart';

/// Pure Dart parser & validator for CSV question-bank imports (MVP §14).
/// Columns: `type,text,optionA,optionB,optionC,optionD,correct,points,explanation,tags`.
class QuestionImportLogic {
  const QuestionImportLogic({CsvExportService? csvService})
      : _csvService = csvService ?? const CsvExportService();

  final CsvExportService _csvService;

  static const List<String> templateHeaders = [
    'type', 'text', 'optionA', 'optionB', 'optionC', 'optionD',
    'correct', 'points', 'explanation', 'tags',
  ];

  String buildTemplateCsv() =>
      _csvService.encode(headers: templateHeaders, rows: const []);

  QuestionImportReport parseAndValidate(
    String rawCsv, {
    required String createdByUid,
  }) {
    final rows = _csvService.parse(rawCsv);
    final valid = <BankQuestion>[];
    final errors = <QuestionImportError>[];
    final now = DateTime.now().toUtc();

    for (var i = 1; i < rows.length; i++) {
      final row = rows[i];
      if (row.isEmpty) continue;
      final parsed = _parseRow(row, i + 1, createdByUid, now);
      if (parsed.error != null) {
        errors.add(parsed.error!);
      } else if (parsed.question != null) {
        valid.add(parsed.question!);
      }
    }
    return QuestionImportReport(validQuestions: valid, errors: errors);
  }

  ({BankQuestion? question, QuestionImportError? error}) _parseRow(
    List<dynamic> r,
    int rowNum,
    String uid,
    DateTime now,
  ) {
    String col(int idx) => idx < r.length ? r[idx].toString().trim() : '';
    final typeRaw = col(0).toLowerCase();
    final text = col(1);
    final points = double.tryParse(col(7)) ?? 0;
    if (text.isEmpty) {
      return (question: null, error: QuestionImportError(rowNumber: rowNum, message: 'Missing question text'));
    }
    if (points <= 0) {
      return (question: null, error: QuestionImportError(rowNumber: rowNum, message: 'Points must be > 0'));
    }
    final type = switch (typeRaw) {
      'mcq' => QuestionType.mcq,
      'truefalse' => QuestionType.truefalse,
      'open' => QuestionType.open,
      _ => null,
    };
    if (type == null) {
      return (question: null, error: QuestionImportError(rowNumber: rowNum, message: 'Unknown type: $typeRaw'));
    }
    final options = <QuestionOption>[];
    if (type == QuestionType.mcq) {
      for (final entry in [('A', col(2)), ('B', col(3)), ('C', col(4)), ('D', col(5))]) {
        if (entry.$2.isNotEmpty) options.add(QuestionOption(id: entry.$1, text: entry.$2));
      }
      if (options.length < 2) {
        return (question: null, error: QuestionImportError(rowNumber: rowNum, message: 'MCQ needs at least 2 options'));
      }
    }
    final correctRaw = col(6);
    final Object? answer = switch (type) {
      QuestionType.mcq => options.any((o) => o.id == correctRaw.toUpperCase())
          ? correctRaw.toUpperCase()
          : null,
      QuestionType.truefalse => _parseBool(correctRaw),
      QuestionType.open => correctRaw,
    };
    if (answer == null) {
      return (question: null, error: QuestionImportError(rowNumber: rowNum, message: 'Invalid correct answer: $correctRaw'));
    }
    final tags = col(9).split(',').map((t) => t.trim()).where((t) => t.isNotEmpty).toList();
    return (
      error: null,
      question: BankQuestion(
        id: '',
        type: type,
        text: text,
        options: options,
        answer: answer,
        explanation: col(8),
        points: points,
        tags: tags,
        createdAt: now,
        createdBy: uid,
        updatedAt: now,
      ),
    );
  }

  bool? _parseBool(String raw) => switch (raw.toLowerCase()) {
        'true' || '1' || 'yes' => true,
        'false' || '0' || 'no' => false,
        _ => null,
      };
}

