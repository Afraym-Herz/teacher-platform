import '../../../../core/result/result.dart';
import '../../../../core/utils/pagination_state.dart';
import '../../../homework/domain/entities/homework_entities.dart';
import '../entities/exam_entities.dart';

/// Repository contract for exams, keys, submissions, chunked grading & marker.
abstract interface class ExamRepository {
  FutureResult<List<Exam>> getExams({required bool publishedOnly, int? limit});
  FutureResult<Exam?> getExam(String examId);
  FutureResult<Exam> saveExam(Exam exam);
  FutureResult<List<ExamQuestion>> getQuestions(String examId);
  FutureResult<Unit> saveDraftQuestions({
    required String examId,
    required List<ExamQuestion> questions,
  });
  FutureResult<Unit> publishExam({
    required Exam exam,
    required List<ExamQuestion> questions,
    required ExamKey key,
  });
  FutureResult<Unit> ensureNoSubmissions(String examId);
  FutureResult<Unit> unpublishExam(String examId);
  FutureResult<Unit> deleteDraftExam(String examId);

  FutureResult<ExamKey?> getExamKey(String examId);
  FutureResult<ExamSubmission?> getSubmission(String submissionId);
  FutureResult<List<ExamSubmission>> getStudentSubmissions(String uid);
  FutureResult<List<ExamSubmission>> getSubmissionsForExam(String examId);
  FutureResult<PaginationState<ExamSubmission>> getReviewQueue({
    required int limit,
    String? startAfterId,
  });

  FutureResult<ExamSubmission> startExam({
    required String examId,
    required String studentUid,
  });
  FutureResult<Unit> saveExamAnswers({
    required String submissionId,
    required Map<String, Object?> answers,
  });
  FutureResult<Unit> submitExam({
    required String submissionId,
    required Map<String, Object?> answers,
  });

  FutureResult<Unit> writeGradedSubmissionsChunk(
    List<
        ({
          String submissionId,
          double autoScore,
          double finalScore,
          ExamSubmissionStatus status,
          String gradedByUid,
        })> chunk,
  );
  FutureResult<Unit> markExamGraded({
    required String examId,
    required String gradedByUid,
  });
  FutureResult<Unit> saveExamAnswerReview({
    required String submissionId,
    required String questionId,
    required AnswerReview review,
  });
  FutureResult<Unit> finishExamReview({
    required String submissionId,
    required double manualScore,
    required double finalScore,
    required String gradedByUid,
  });
  FutureResult<Unit> resetExamAttempt(String submissionId);

  // Local exam-in-progress marker (Hive) for app-kill recovery.
  Future<ExamMarker?> readExamMarker();
  Future<void> writeExamMarker(ExamMarker marker);
  Future<void> clearExamMarker();
}

