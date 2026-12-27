import 'dart:typed_data';

import '../../../../core/result/result.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../entities/question.dart';
import '../logic/question_import_logic.dart';
import '../repositories/question_bank_repository.dart';

/// Business service for question bank CRUD, paged search, and CSV import.
class QuestionBankService {
  QuestionBankService({
    required this._repository,
    this._importLogic = const QuestionImportLogic(),
    this.logAudit,
  });

  final QuestionBankRepository _repository;
  final QuestionImportLogic _importLogic;
  final Future<void> Function(
    String action,
    String targetType,
    String targetId,
    Map<String, dynamic> details,
  )? logAudit;

  FutureResult<PaginationState<BankQuestion>> getQuestions({
    String? tag,
    String? startAfterId,
  }) =>
      _repository.getQuestions(
        limit: FirebaseConstants.pageQuestions,
        tag: tag,
        startAfterId: startAfterId,
      );

  FutureResult<BankQuestion?> getQuestion(String questionId) =>
      _repository.getQuestion(questionId);

  FutureResult<BankQuestion> saveQuestion(BankQuestion question) async {
    final res = await _repository.saveQuestion(question);
    await res.fold(
      (_) async {},
      (saved) => logAudit?.call('saveQuestion', 'question', saved.id, {}),
    );
    return res;
  }

  FutureResult<Unit> deleteQuestion(String questionId) async {
    final res = await _repository.deleteQuestion(questionId);
    await res.fold(
      (_) async {},
      (_) => logAudit?.call('deleteQuestion', 'question', questionId, {}),
    );
    return res;
  }

  QuestionImportReport validateCsvImport(
    String rawCsv, {
    required String createdByUid,
  }) =>
      _importLogic.parseAndValidate(rawCsv, createdByUid: createdByUid);

  FutureResult<int> importValidatedQuestions(List<BankQuestion> questions) async {
    final res = await _repository.importQuestionsBatch(questions);
    await res.fold(
      (_) async {},
      (count) => logAudit?.call('importQuestions', 'question', 'batch', {
        'count': count,
      }),
    );
    return res;
  }

  String buildTemplateCsv() => _importLogic.buildTemplateCsv();

  FutureResult<String> uploadBankImage({
    required String questionId,
    required String fileName,
    required Uint8List bytes,
  }) =>
      _repository.uploadBankImage(
        questionId: questionId,
        fileName: fileName,
        bytes: bytes,
      );

  FutureResult<String> getImageUrl(String storagePath) =>
      _repository.getImageUrl(storagePath);
}
