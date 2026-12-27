import '../../../../core/result/result.dart';
import '../../../../core/utils/pagination_state.dart';
import '../entities/homework_entities.dart';

/// Repository contract for homework, revision, keys, submissions, and deadlines.
abstract interface class HomeworkRepository {
  FutureResult<List<Homework>> getHomeworksForLesson({
    required String lessonId,
    required bool publishedOnly,
  });
  FutureResult<List<Homework>> getHomeworksForLessons({
    required List<String> lessonIds,
    required bool publishedOnly,
  });
  FutureResult<Homework?> getHomework(String homeworkId);
  FutureResult<Homework> saveHomework(Homework homework);
  FutureResult<List<HomeworkQuestion>> getQuestions(String homeworkId);
  FutureResult<Unit> saveDraftQuestions({
    required String homeworkId,
    required List<HomeworkQuestion> questions,
    required bool isRevision,
  });
  FutureResult<Unit> publishHomework({
    required Homework homework,
    required List<HomeworkQuestion> questions,
    required HomeworkKey? key,
  });
  FutureResult<Unit> unpublishOrDeleteCheck(String homeworkId);
  FutureResult<Unit> unpublishHomework(String homeworkId);
  FutureResult<Unit> deleteDraftHomework(String homeworkId);

  FutureResult<HomeworkKey?> getHomeworkKey(String homeworkId);
  FutureResult<HomeworkSubmission?> getSubmission(String submissionId);
  FutureResult<List<HomeworkSubmission>> getStudentSubmissions(String uid);
  FutureResult<PaginationState<HomeworkSubmission>> getReviewQueue({
    required int limit,
    String? startAfterId,
  });
  FutureResult<Unit> submitHomework(HomeworkSubmission submission);
  FutureResult<Unit> saveAnswerReview({
    required String submissionId,
    required String questionId,
    required AnswerReview review,
  });
  FutureResult<Unit> finishReview({
    required String submissionId,
    required double manualScore,
    required double finalScore,
    required String gradedByUid,
  });
  FutureResult<Unit> updateRecalculatedScore({
    required String submissionId,
    required double autoScore,
    required double manualScore,
    required double finalScore,
    required String verifiedByUid,
  });
  FutureResult<Unit> deleteSubmission(String submissionId);

  FutureResult<List<StudentDeadline>> getStudentDeadlines(String uid);
  FutureResult<Unit> extendDeadline({
    required String studentUid,
    required String homeworkId,
    required DateTime dueAt,
    required String extendedByUid,
  });

  // Local drafts (Hive only, never queued to Firestore).
  Future<Map<String, Object?>?> loadDraft(String homeworkId);
  Future<void> saveDraft(String homeworkId, Map<String, Object?> answers);
  Future<void> clearDraft(String homeworkId);
}

