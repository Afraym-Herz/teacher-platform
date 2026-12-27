import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/errors/firebase_exception_mapper.dart';
import '../../../../core/result/result.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../../../homework/domain/entities/homework_entities.dart';
import '../../domain/entities/exam_entities.dart';
import '../../domain/logic/exam_logic.dart';
import '../../domain/repositories/exam_repository.dart';
import '../models/exam_models.dart';

class FirebaseExamRepository implements ExamRepository {
  const FirebaseExamRepository({
    required this._firestore,
    required LocalStorageService localStorage,
  })  : _local = localStorage;

  final FirebaseFirestore _firestore;
  final LocalStorageService _local;

  CollectionReference<Map<String, dynamic>> get _exams =>
      _firestore.collection(FirebaseConstants.exams);
  CollectionReference<Map<String, dynamic>> get _keys =>
      _firestore.collection(FirebaseConstants.examKeys);
  CollectionReference<Map<String, dynamic>> get _subs =>
      _firestore.collection(FirebaseConstants.examSubmissions);

  @override
  FutureResult<List<Exam>> getExams({required bool publishedOnly, int? limit}) =>
      _guard(() async {
        Query<Map<String, dynamic>> q = _exams;
        if (publishedOnly) {
          q = q.where('status', isEqualTo: FirebaseConstants.statusPublished);
        }
        q = q.orderBy('startAt');
        if (limit != null) q = q.limit(limit);
        final snap = await q.get();
        return snap.docs
            .map((d) => ExamModel.fromJson({...d.data(), 'id': d.id}).toDomain())
            .toList();
      });

  @override
  FutureResult<Exam?> getExam(String id) => _guard(() async {
        final s = await _exams.doc(id).get();
        if (!s.exists || s.data() == null) return null;
        return ExamModel.fromJson({...s.data()!, 'id': s.id}).toDomain();
      });

  @override
  FutureResult<Exam> saveExam(Exam e) => _guard(() async {
        final ref = e.id.isEmpty ? _exams.doc() : _exams.doc(e.id);
        await ref.set({
          'title': e.title,
          'desc': e.description,
          'startAt': Timestamp.fromDate(e.startAt),
          'endAt': Timestamp.fromDate(e.endAt),
          'durationMin': e.durationMin,
          'shuffle': e.shuffle,
          'totalPoints': e.totalPoints,
          'status': e.status.name,
          'createdBy': e.createdBy,
          'createdAt': e.id.isEmpty
              ? FieldValue.serverTimestamp()
              : Timestamp.fromDate(e.createdAt),
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
        final snap = await ref.get();
        return ExamModel.fromJson({...snap.data()!, 'id': snap.id}).toDomain();
      });

  @override
  FutureResult<List<ExamQuestion>> getQuestions(String examId) =>
      _guard(() async {
        final snap = await _exams
            .doc(examId)
            .collection(FirebaseConstants.questions)
            .orderBy('order')
            .get();
        return snap.docs
            .map((d) =>
                ExamQuestionModel.fromJson({...d.data(), 'id': d.id}).toDomain())
            .toList();
      });

  @override
  FutureResult<Unit> saveDraftQuestions({
    required String examId,
    required List<ExamQuestion> questions,
  }) =>
      _guard(() async {
        final col = _exams.doc(examId).collection(FirebaseConstants.questions);
        final wb = _firestore.batch();
        for (final q in questions) {
          wb.set(q.id.isEmpty ? col.doc() : col.doc(q.id), {
            'order': q.order,
            'type': q.type.name,
            'text': q.text,
            'imagePath': q.imagePath,
            'options': q.options.map((o) => {'id': o.id, 'text': o.text}).toList(),
            'points': q.points,
          });
        }
        await wb.commit();
        return unit;
      });

  @override
  FutureResult<Unit> publishExam({
    required Exam exam,
    required List<ExamQuestion> questions,
    required ExamKey key,
  }) =>
      _guard(() async {
        final total = questions.fold<double>(0, (s, q) => s + q.points);
        final wb = _firestore.batch();
        wb.set(_keys.doc(exam.id), {'answers': key.answers});
        wb.update(_exams.doc(exam.id), {
          'status': FirebaseConstants.statusPublished,
          'totalPoints': total,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        await wb.commit();
        return unit;
      });

  @override
  FutureResult<Unit> ensureNoSubmissions(String examId) => _guard(() async {
        final snap = await _subs.where('examId', isEqualTo: examId).limit(1).get();
        if (snap.docs.isNotEmpty) throw StateError('has_submissions');
        return unit;
      });

  @override
  FutureResult<Unit> unpublishExam(String examId) => _guard(() async {
        await _exams.doc(examId).update({
          'status': FirebaseConstants.statusDraft,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        return unit;
      });

  @override
  FutureResult<Unit> deleteDraftExam(String examId) => _guard(() async {
        await _exams.doc(examId).delete();
        return unit;
      });

  @override
  FutureResult<ExamKey?> getExamKey(String examId) => _guard(() async {
        final s = await _keys.doc(examId).get();
        if (!s.exists || s.data() == null) return null;
        return ExamKey(
          examId: examId,
          answers: Map<String, Object?>.from(
            s.data()!['answers'] as Map? ?? const {},
          ),
        );
      });

  @override
  FutureResult<ExamSubmission?> getSubmission(String id) => _guard(() async {
        final s = await _subs.doc(id).get();
        if (!s.exists || s.data() == null) return null;
        return ExamSubmissionModel.fromJson({...s.data()!, 'id': s.id}).toDomain();
      });

  @override
  FutureResult<List<ExamSubmission>> getStudentSubmissions(String uid) =>
      _guard(() async {
        final snap = await _subs
            .where('studentId', isEqualTo: uid)
            .orderBy('startedAt', descending: true)
            .get();
        return snap.docs
            .map((d) =>
                ExamSubmissionModel.fromJson({...d.data(), 'id': d.id}).toDomain())
            .toList();
      });

  @override
  FutureResult<List<ExamSubmission>> getSubmissionsForExam(String examId) =>
      _guard(() async {
        final snap = await _subs.where('examId', isEqualTo: examId).get();
        return snap.docs
            .map((d) =>
                ExamSubmissionModel.fromJson({...d.data(), 'id': d.id}).toDomain())
            .toList();
      });

  @override
  FutureResult<PaginationState<ExamSubmission>> getReviewQueue({
    required int limit,
    String? startAfterId,
  }) =>
      _guard(() async {
        var q = _firestore
            .collectionGroup(FirebaseConstants.examSubmissions)
            .where('status', isEqualTo: FirebaseConstants.statusNeedsReview)
            .limit(limit);
        if (startAfterId != null) {
          final c = await _subs.doc(startAfterId).get();
          if (c.exists) q = q.startAfterDocument(c);
        }
        final snap = await q.get();
        return PaginationState(
          items: snap.docs
              .map((d) =>
                  ExamSubmissionModel.fromJson({...d.data(), 'id': d.id})
                      .toDomain())
              .toList(),
          hasMore: snap.docs.length == limit,
          lastCursorId: snap.docs.isEmpty ? null : snap.docs.last.id,
        );
      });

  @override
  FutureResult<ExamSubmission> startExam({
    required String examId,
    required String studentUid,
  }) =>
      _guard(() async {
        final id = ExamLogic.submissionId(examId, studentUid);
        await _subs.doc(id).set({
          'studentId': studentUid,
          'examId': examId,
          'startedAt': FieldValue.serverTimestamp(),
          'status': FirebaseConstants.statusInProgress,
          'answers': <String, dynamic>{},
          'reviews': <String, dynamic>{},
        });
        final snap = await _subs.doc(id).get();
        return ExamSubmissionModel.fromJson({...snap.data()!, 'id': snap.id})
            .toDomain();
      });

  @override
  FutureResult<Unit> saveExamAnswers({
    required String submissionId,
    required Map<String, Object?> answers,
  }) =>
      _guard(() async {
        await _subs.doc(submissionId).update({
          'answers': answers,
          'status': FirebaseConstants.statusInProgress,
        });
        return unit;
      });

  @override
  FutureResult<Unit> submitExam({
    required String submissionId,
    required Map<String, Object?> answers,
  }) =>
      _guard(() async {
        await _subs.doc(submissionId).update({
          'answers': answers,
          'status': FirebaseConstants.statusSubmitted,
          'submittedAt': FieldValue.serverTimestamp(),
        });
        return unit;
      });

  @override
  FutureResult<Unit> writeGradedSubmissionsChunk(
    List<
            ({
              String submissionId,
              double autoScore,
              double finalScore,
              ExamSubmissionStatus status,
              String gradedByUid,
            })>
        chunk,
  ) =>
      _guard(() async {
        final wb = _firestore.batch();
        for (final item in chunk) {
          wb.update(_subs.doc(item.submissionId), {
            'autoScore': item.autoScore,
            'finalScore': item.finalScore,
            'status': item.status.name,
            'gradedAt': FieldValue.serverTimestamp(),
            'gradedBy': item.gradedByUid,
          });
        }
        await wb.commit();
        return unit;
      });

  @override
  FutureResult<Unit> markExamGraded({
    required String examId,
    required String gradedByUid,
  }) =>
      _guard(() async {
        await _exams.doc(examId).update({
          'status': FirebaseConstants.statusGraded,
          'gradedAt': FieldValue.serverTimestamp(),
          'gradedBy': gradedByUid,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        return unit;
      });

  @override
  FutureResult<Unit> saveExamAnswerReview({
    required String submissionId,
    required String questionId,
    required AnswerReview review,
  }) =>
      _guard(() async {
        await _subs.doc(submissionId).update({
          'reviews.$questionId': {
            'score': review.score,
            'comment': review.comment,
            'reviewedAt': FieldValue.serverTimestamp(),
            'reviewedBy': review.reviewedBy,
          },
        });
        return unit;
      });

  @override
  FutureResult<Unit> finishExamReview({
    required String submissionId,
    required double manualScore,
    required double finalScore,
    required String gradedByUid,
  }) =>
      _guard(() async {
        await _subs.doc(submissionId).update({
          'manualScore': manualScore,
          'finalScore': finalScore,
          'status': FirebaseConstants.statusGraded,
          'gradedAt': FieldValue.serverTimestamp(),
          'gradedBy': gradedByUid,
        });
        return unit;
      });

  @override
  FutureResult<Unit> resetExamAttempt(String id) => _guard(() async {
        await _subs.doc(id).delete();
        return unit;
      });

  @override
  Future<ExamMarker?> readExamMarker() async {
    final json = _local.readJson(LocalStorageService.keyExamMarker);
    if (json == null) return null;
    return ExamMarker(
      examId: json['examId'] as String,
      submissionId: json['submissionId'] as String,
      startedAt: DateTime.parse(json['startedAt'] as String).toUtc(),
    );
  }

  @override
  Future<void> writeExamMarker(ExamMarker marker) => _local.writeJson(
        LocalStorageService.keyExamMarker,
        {
          'examId': marker.examId,
          'submissionId': marker.submissionId,
          'startedAt': marker.startedAt.toIso8601String(),
        },
      );

  @override
  Future<void> clearExamMarker() =>
      _local.remove(LocalStorageService.keyExamMarker);

  FutureResult<T> _guard<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } catch (error) {
      if (error is StateError && error.message == 'has_submissions') {
        return Left(Failure.conflict('exams_has_submissions'));
      }
      return Left(mapUnknownException(error));
    }
  }
}

