import 'dart:typed_data';

import '../../../../core/result/result.dart';
import '../../../../core/utils/pagination_state.dart';
import '../entities/question.dart';

/// Repository contract for the staff question bank (`questions/{id}`).
abstract interface class QuestionBankRepository {
  FutureResult<PaginationState<BankQuestion>> getQuestions({
    required int limit,
    String? tag,
    String? startAfterId,
  });
  FutureResult<BankQuestion?> getQuestion(String questionId);
  FutureResult<BankQuestion> saveQuestion(BankQuestion question);
  FutureResult<int> importQuestionsBatch(List<BankQuestion> questions);
  FutureResult<Unit> deleteQuestion(String questionId);
  FutureResult<String> uploadBankImage({
    required String questionId,
    required String fileName,
    required Uint8List bytes,
  });
  FutureResult<String> getImageUrl(String storagePath);
}

