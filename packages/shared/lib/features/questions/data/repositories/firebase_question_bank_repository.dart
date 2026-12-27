import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/errors/firebase_exception_mapper.dart';
import '../../../../core/result/result.dart';
import '../../../../core/utils/chunk_utils.dart';
import '../../../../core/utils/firebase_constants.dart';
import '../../../../core/utils/pagination_state.dart';
import '../../domain/entities/question.dart';
import '../../domain/repositories/question_bank_repository.dart';
import '../models/question_model.dart';

class FirebaseQuestionBankRepository implements QuestionBankRepository {
  FirebaseQuestionBankRepository({
    required this._firestore,
    required this._storage,
    Uuid? uuid,
  })  : _uuid = uuid ?? const Uuid();

  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;
  final Uuid _uuid;

  CollectionReference<Map<String, dynamic>> get _col =>
      _firestore.collection(FirebaseConstants.questions);

  @override
  FutureResult<PaginationState<BankQuestion>> getQuestions({
    required int limit,
    String? tag,
    String? startAfterId,
  }) =>
      _guard(() async {
        Query<Map<String, dynamic>> q = _col;
        if (tag != null && tag.isNotEmpty) {
          q = q.where('tags', arrayContains: tag);
        }
        q = q.orderBy('createdAt', descending: true).limit(limit);
        if (startAfterId != null) {
          final c = await _col.doc(startAfterId).get();
          if (c.exists) q = q.startAfterDocument(c);
        }
        final snap = await q.get();
        final items = snap.docs
            .map((d) =>
                QuestionModel.fromJson({...d.data(), 'id': d.id}).toDomain())
            .toList();
        return PaginationState(
          items: items,
          hasMore: snap.docs.length == limit,
          lastCursorId: snap.docs.isEmpty ? null : snap.docs.last.id,
        );
      });

  @override
  FutureResult<BankQuestion?> getQuestion(String questionId) =>
      _guard(() async {
        final snap = await _col.doc(questionId).get();
        if (!snap.exists || snap.data() == null) return null;
        return QuestionModel.fromJson({...snap.data()!, 'id': snap.id})
            .toDomain();
      });

  @override
  FutureResult<BankQuestion> saveQuestion(BankQuestion q) => _guard(() async {
        final ref = q.id.isEmpty ? _col.doc() : _col.doc(q.id);
        await ref.set(_toMap(q, isCreate: q.id.isEmpty), SetOptions(merge: true));
        final snap = await ref.get();
        return QuestionModel.fromJson({...snap.data()!, 'id': snap.id}).toDomain();
      });

  @override
  FutureResult<int> importQuestionsBatch(List<BankQuestion> questions) =>
      _guard(() async {
        for (final chunk
            in ChunkUtils.chunk(questions, FirebaseConstants.batchChunkSize)) {
          final wb = _firestore.batch();
          for (final q in chunk) {
            wb.set(_col.doc(), _toMap(q, isCreate: true));
          }
          await wb.commit();
        }
        return questions.length;
      });

  @override
  FutureResult<Unit> deleteQuestion(String questionId) => _guard(() async {
        await _col.doc(questionId).delete();
        return unit;
      });

  @override
  FutureResult<String> uploadBankImage({
    required String questionId,
    required String fileName,
    required Uint8List bytes,
  }) =>
      _guard(() async {
        final path = '${FirebaseConstants.questionImagesPrefix}/'
            '${FirebaseConstants.questionImagesBank}/$questionId/${_uuid.v4()}';
        await _storage.ref(path).putData(bytes);
        return path;
      });

  @override
  FutureResult<String> getImageUrl(String storagePath) =>
      _guard(() => _storage.ref(storagePath).getDownloadURL());

  Map<String, dynamic> _toMap(BankQuestion q, {required bool isCreate}) => {
        'type': q.type.name,
        'text': q.text,
        'imagePath': q.imagePath,
        'options': q.options.map((o) => {'id': o.id, 'text': o.text}).toList(),
        'answer': q.answer,
        'explanation': q.explanation,
        'points': q.points,
        'tags': q.tags,
        'createdBy': q.createdBy,
        'createdAt': isCreate
            ? FieldValue.serverTimestamp()
            : Timestamp.fromDate(q.createdAt),
        'updatedAt': FieldValue.serverTimestamp(),
      };

  FutureResult<T> _guard<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } catch (error) {
      return Left(mapUnknownException(error));
    }
  }
}

