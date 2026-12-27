import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/errors/firebase_exception_mapper.dart';
import '../../../../core/result/result.dart';
import '../../../../core/services/local_storage_service.dart';
import '../../../../core/utils/chunk_utils.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../../domain/entities/homework_entities.dart';
import '../../domain/repositories/homework_repository.dart';
import '../models/homework_models.dart';

class FirebaseHomeworkRepository implements HomeworkRepository {
  const FirebaseHomeworkRepository({
    required this._firestore,
    required LocalStorageService localStorage,
  })  : _local = localStorage;

  final FirebaseFirestore _firestore;
  final LocalStorageService _local;

  CollectionReference<Map<String, dynamic>> get _homeworks =>
      _firestore.collection(FirebaseConstants.homeworks);
  CollectionReference<Map<String, dynamic>> get _keys =>
      _firestore.collection(FirebaseConstants.homeworkKeys);
  CollectionReference<Map<String, dynamic>> get _subs =>
      _firestore.collection(FirebaseConstants.homeworkSubmissions);

  @override
  FutureResult<List<Homework>> getHomeworksForLesson({
    required String lessonId,
    required bool publishedOnly,
  }) =>
      _guard(() async {
        Query<Map<String, dynamic>> q =
            _homeworks.where('lessonId', isEqualTo: lessonId);
        if (publishedOnly) {
          q = q.where('status', isEqualTo: FirebaseConstants.statusPublished);
        }
        final snap = await q.get();
        return snap.docs
            .map((d) =>
                HomeworkModel.fromJson({...d.data(), 'id': d.id}).toDomain())
            .toList();
      });

  @override
  FutureResult<List<Homework>> getHomeworksForLessons({
    required List<String> lessonIds,
    required bool publishedOnly,
  }) =>
      _guard(() async {
        if (lessonIds.isEmpty) return [];
        final list = <Homework>[];
        for (final c in ChunkUtils.chunk(
          lessonIds,
          FirebaseConstants.whereInChunkSize,
        )) {
          Query<Map<String, dynamic>> q = _homeworks.where('lessonId', whereIn: c);
          if (publishedOnly) {
            q = q.where('status', isEqualTo: FirebaseConstants.statusPublished);
          }
          final snap = await q.get();
          list.addAll(snap.docs.map((d) =>
              HomeworkModel.fromJson({...d.data(), 'id': d.id}).toDomain()));
        }
        return list;
      });

  @override
  FutureResult<Homework?> getHomework(String id) => _guard(() async {
        final s = await _homeworks.doc(id).get();
        if (!s.exists || s.data() == null) return null;
        return HomeworkModel.fromJson({...s.data()!, 'id': s.id}).toDomain();
      });

  @override
  FutureResult<Homework> saveHomework(Homework hw) => _guard(() async {
        final ref = hw.id.isEmpty ? _homeworks.doc() : _homeworks.doc(hw.id);
        await ref.set({
          'lessonId': hw.lessonId,
          'title': hw.title,
          'kind': hw.kind.name,
          'dueAt': Timestamp.fromDate(hw.dueAt),
          'showAnswers': hw.showAnswers,
          'totalPoints': hw.totalPoints,
          'status': hw.status.name,
          'createdBy': hw.createdBy,
          'createdAt': hw.id.isEmpty
              ? FieldValue.serverTimestamp()
              : Timestamp.fromDate(hw.createdAt),
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
        return (await _homeworks.doc(ref.id).get().then(
              (s) => HomeworkModel.fromJson({...s.data()!, 'id': s.id}).toDomain(),
            ));
      });

  @override
  FutureResult<List<HomeworkQuestion>> getQuestions(String hwId) =>
      _guard(() async {
        final snap = await _homeworks
            .doc(hwId)
            .collection(FirebaseConstants.questions)
            .orderBy('order')
            .get();
        return snap.docs
            .map((d) => HomeworkQuestionModel.fromJson({...d.data(), 'id': d.id})
                .toDomain())
            .toList();
      });

  @override
  FutureResult<Unit> saveDraftQuestions({
    required String homeworkId,
    required List<HomeworkQuestion> questions,
    required bool isRevision,
  }) =>
      _guard(() async {
        final col =
            _homeworks.doc(homeworkId).collection(FirebaseConstants.questions);
        final wb = _firestore.batch();
        for (final q in questions) {
          final data = <String, dynamic>{
            'order': q.order,
            'type': q.type.name,
            'text': q.text,
            'imagePath': q.imagePath,
            'options': q.options.map((o) => {'id': o.id, 'text': o.text}).toList(),
            'points': q.points,
          };
          if (isRevision) {
            data['answer'] = q.answer;
            data['explanation'] = q.explanation ?? '';
          }
          wb.set(q.id.isEmpty ? col.doc() : col.doc(q.id), data);
        }
        await wb.commit();
        return unit;
      });

  @override
  FutureResult<Unit> publishHomework({
    required Homework homework,
    required List<HomeworkQuestion> questions,
    required HomeworkKey? key,
  }) =>
      _guard(() async {
        final total = questions.fold<double>(0, (s, q) => s + q.points);
        final wb = _firestore.batch();
        if (key != null && !homework.isRevision) {
          wb.set(_keys.doc(homework.id), {
            'answers': key.answers,
            'explanations': key.explanations,
          });
        }
        wb.update(_homeworks.doc(homework.id), {
          'status': FirebaseConstants.statusPublished,
          'totalPoints': total,
          'publishedAt': FieldValue.serverTimestamp(),
          'updatedAt': FieldValue.serverTimestamp(),
        });
        await wb.commit();
        return unit;
      });

  @override
  FutureResult<Unit> unpublishOrDeleteCheck(String hwId) => _guard(() async {
        final snap =
            await _subs.where('homeworkId', isEqualTo: hwId).limit(1).get();
        if (snap.docs.isNotEmpty) throw StateError('has_submissions');
        return unit;
      });

  @override
  FutureResult<Unit> unpublishHomework(String hwId) => _guard(() async {
        await _homeworks.doc(hwId).update({
          'status': FirebaseConstants.statusDraft,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        return unit;
      });

  @override
  FutureResult<Unit> deleteDraftHomework(String hwId) => _guard(() async {
        await _homeworks.doc(hwId).delete();
        return unit;
      });

  @override
  FutureResult<HomeworkKey?> getHomeworkKey(String hwId) => _guard(() async {
        final s = await _keys.doc(hwId).get();
        if (!s.exists || s.data() == null) return null;
        final d = s.data()!;
        return HomeworkKey(
          homeworkId: hwId,
          answers: Map<String, Object?>.from(d['answers'] as Map? ?? const {}),
          explanations:
              Map<String, String>.from(d['explanations'] as Map? ?? const {}),
        );
      });

  @override
  FutureResult<HomeworkSubmission?> getSubmission(String id) => _guard(() async {
        final s = await _subs.doc(id).get();
        if (!s.exists || s.data() == null) return null;
        return HomeworkSubmissionModel.fromJson({...s.data()!, 'id': s.id})
            .toDomain();
      });

  @override
  FutureResult<List<HomeworkSubmission>> getStudentSubmissions(String uid) =>
      _guard(() async {
        final snap = await _subs
            .where('studentId', isEqualTo: uid)
            .orderBy('submittedAt', descending: true)
            .get();
        return snap.docs
            .map((d) =>
                HomeworkSubmissionModel.fromJson({...d.data(), 'id': d.id})
                    .toDomain())
            .toList();
      });

  @override
  FutureResult<PaginationState<HomeworkSubmission>> getReviewQueue({
    required int limit,
    String? startAfterId,
  }) =>
      _guard(() async {
        var q = _firestore
            .collectionGroup(FirebaseConstants.homeworkSubmissions)
            .where('status', isEqualTo: FirebaseConstants.statusNeedsReview)
            .orderBy('submittedAt')
            .limit(limit);
        if (startAfterId != null) {
          final c = await _subs.doc(startAfterId).get();
          if (c.exists) q = q.startAfterDocument(c);
        }
        final snap = await q.get();
        return PaginationState(
          items: snap.docs
              .map((d) =>
                  HomeworkSubmissionModel.fromJson({...d.data(), 'id': d.id})
                      .toDomain())
              .toList(),
          hasMore: snap.docs.length == limit,
          lastCursorId: snap.docs.isEmpty ? null : snap.docs.last.id,
        );
      });

  @override
  FutureResult<Unit> submitHomework(HomeworkSubmission s) => _guard(() async {
        await _subs.doc(s.id).set({
          'studentId': s.studentId,
          'homeworkId': s.homeworkId,
          'status': s.status.name,
          'answers': s.answers,
          'autoScore': s.autoScore,
          'manualScore': null,
          'finalScore': null,
          'scoreVerified': false,
          'reviews': <String, dynamic>{},
          'submittedAt': FieldValue.serverTimestamp(),
          'gradedAt': null,
          'gradedBy': null,
        });
        return unit;
      });

  @override
  FutureResult<Unit> saveAnswerReview({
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
  FutureResult<Unit> finishReview({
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
  FutureResult<Unit> updateRecalculatedScore({
    required String submissionId,
    required double autoScore,
    required double manualScore,
    required double finalScore,
    required String verifiedByUid,
  }) =>
      _guard(() async {
        await _subs.doc(submissionId).update({
          'autoScore': autoScore,
          'manualScore': manualScore,
          'finalScore': finalScore,
          'scoreVerified': true,
          'gradedBy': verifiedByUid,
        });
        return unit;
      });

  @override
  FutureResult<Unit> deleteSubmission(String id) => _guard(() async {
        await _subs.doc(id).delete();
        return unit;
      });

  @override
  FutureResult<List<StudentDeadline>> getStudentDeadlines(String uid) =>
      _guard(() async {
        final snap = await _firestore
            .collection(FirebaseConstants.users)
            .doc(uid)
            .collection(FirebaseConstants.deadlines)
            .get();
        return snap.docs
            .map((d) =>
                StudentDeadlineModel.fromJson({...d.data(), 'homeworkId': d.id})
                    .toDomain())
            .toList();
      });

  @override
  FutureResult<Unit> extendDeadline({
    required String studentUid,
    required String homeworkId,
    required DateTime dueAt,
    required String extendedByUid,
  }) =>
      _guard(() async {
        await _firestore
            .collection(FirebaseConstants.users)
            .doc(studentUid)
            .collection(FirebaseConstants.deadlines)
            .doc(homeworkId)
            .set({
          'dueAt': Timestamp.fromDate(dueAt),
          'extendedBy': extendedByUid,
          'extendedAt': FieldValue.serverTimestamp(),
        });
        return unit;
      });

  @override
  Future<Map<String, Object?>?> loadDraft(String hwId) async =>
      _local.readJson('${LocalStorageService.keyHomeworkDraftPrefix}$hwId');

  @override
  Future<void> saveDraft(String hwId, Map<String, Object?> answers) =>
      _local.writeJson(
        '${LocalStorageService.keyHomeworkDraftPrefix}$hwId',
        answers,
      );

  @override
  Future<void> clearDraft(String hwId) =>
      _local.remove('${LocalStorageService.keyHomeworkDraftPrefix}$hwId');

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

