import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/utils/firebase_constants.dart';
import '../models/staff_model.dart';
import '../models/staff_request_model.dart';

/// Firestore datasource for `staff/{uid}` and `staffRequests/{uid}`.
class FirebaseStaffDatasource {
  const FirebaseStaffDatasource(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _staffCol =>
      _firestore.collection(FirebaseConstants.staff);

  CollectionReference<Map<String, dynamic>> get _requestsCol =>
      _firestore.collection(FirebaseConstants.staffRequests);

  Stream<StaffModel?> watchOwnStaff(String uid) =>
      _staffCol.doc(uid).snapshots().map(
            (s) => s.exists && s.data() != null
                ? StaffModel.fromJson({...s.data()!, 'uid': s.id})
                : null,
          );

  Stream<StaffRequestModel?> watchOwnRequest(String uid) =>
      _requestsCol.doc(uid).snapshots().map(
            (s) => s.exists && s.data() != null
                ? StaffRequestModel.fromJson({...s.data()!, 'uid': s.id})
                : null,
          );

  Future<StaffModel?> getStaff(String uid) async {
    final s = await _staffCol.doc(uid).get();
    if (!s.exists || s.data() == null) return null;
    return StaffModel.fromJson({...s.data()!, 'uid': s.id});
  }

  Future<List<StaffModel>> getAllStaff() async {
    final qs = await _staffCol.orderBy('createdAt', descending: true).get();
    return qs.docs
        .map((d) => StaffModel.fromJson({...d.data(), 'uid': d.id}))
        .toList();
  }

  Future<List<StaffRequestModel>> getPendingRequests() async {
    final qs = await _requestsCol
        .where('status', isEqualTo: FirebaseConstants.staffPending)
        .orderBy('createdAt')
        .get();
    return qs.docs
        .map((d) => StaffRequestModel.fromJson({...d.data(), 'uid': d.id}))
        .toList();
  }

  Future<StaffRequestModel> createStaffRequest({
    required String uid,
    required String name,
    required String email,
  }) async {
    await _requestsCol.doc(uid).set({
      'name': name,
      'email': email,
      'status': FirebaseConstants.staffPending,
      'createdAt': FieldValue.serverTimestamp(),
    });
    final snap = await _requestsCol.doc(uid).get();
    return StaffRequestModel.fromJson({...snap.data()!, 'uid': snap.id});
  }

  Future<StaffModel> approveAssistant({
    required String requestUid,
    required String name,
    required String approvedByUid,
  }) async {
    final batch = _firestore.batch();
    batch.set(_staffCol.doc(requestUid), {
      'role': FirebaseConstants.roleAssistant,
      'name': name,
      'isActive': true,
      'createdAt': FieldValue.serverTimestamp(),
      'createdBy': approvedByUid,
    });
    batch.update(_requestsCol.doc(requestUid), {
      'status': FirebaseConstants.staffApproved,
    });
    await batch.commit();
    return (await getStaff(requestUid))!;
  }

  Future<void> removeStaff(String uid) => _staffCol.doc(uid).delete();
}

