import 'dart:typed_data';

import '../../../../core/result/result.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../entities/question.dart';
import '../logic/question_import_logic.dart';
import '../repositories/question_bank_repository.dart';

/// Business service for question bank CRUD, paged search, and CSV import.
class QuestionBankService {
  const QuestionBankService({
    required this._repository,
    this._importLogic = const QuestionImportLogic(),
  });

  final QuestionBankRepository _repository;
  final QuestionImportLogic _importLogic;

  FutureResult<PaginationState<BankQuestion>> getQuestions({
    String? tag,
    String? startAfterId,
  }) =>
      _repository.getQuestions(
        limit: FirebaseConstants.pageQuestions,
        tag: tag,
        startAfterId: startAfterId,
      );

  FutureResult<BankQuestion> saveQuestion(BankQuestion question) =>
      _repository.saveQuestion(question);

  FutureResult<Unit> deleteQuestion(String questionId) =>
      _repository.deleteQuestion(questionId);

  QuestionImportReport validateCsvImport(
    String rawCsv, {
    required String createdByUid,
  }) =>
      _importLogic.parseAndValidate(rawCsv, createdByUid: createdByUid);

  FutureResult<int> importValidatedQuestions(List<BankQuestion> questions) =>
      _repository.importQuestionsBatch(questions);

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
}

