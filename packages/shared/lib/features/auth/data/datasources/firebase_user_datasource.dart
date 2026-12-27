import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/utils/firebase_constants.dart';
import '../models/user_model.dart';

/// Firestore datasource for student profiles (`users/{uid}`).
class FirebaseUserDatasource {
  const FirebaseUserDatasource(this._firestore);

  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _doc(String uid) =>
      _firestore.collection(FirebaseConstants.users).doc(uid);

  Stream<UserModel?> watchProfile(String uid) => _doc(uid).snapshots().map(
        (snap) => snap.exists && snap.data() != null
            ? UserModel.fromJson({...snap.data()!, 'uid': snap.id})
            : null,
      );

  Future<UserModel?> getProfile(String uid) async {
    final snap = await _doc(uid).get();
    if (!snap.exists || snap.data() == null) return null;
    return UserModel.fromJson({...snap.data()!, 'uid': snap.id});
  }

  Future<UserModel> createProfile({
    required String uid,
    required String name,
    required String phone,
    required String email,
  }) async {
    await _doc(uid).set({
      'name': name,
      'phone': phone,
      'email': email,
      'deviceId': null,
      'deviceSetAt': null,
      'status': FirebaseConstants.userActive,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    return (await getProfile(uid))!;
  }

  Future<void> updateProfile({
    required String uid,
    required String name,
    required String phone,
  }) =>
      _doc(uid).update({
        'name': name,
        'phone': phone,
        'updatedAt': FieldValue.serverTimestamp(),
      });

  Future<void> registerDevice({
    required String uid,
    required String hashedDeviceId,
  }) =>
      _doc(uid).update({
        'deviceId': hashedDeviceId,
        'deviceSetAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

  Future<void> resetDevice(String uid) => _doc(uid).update({
        'deviceId': null,
        'deviceSetAt': null,
        'updatedAt': FieldValue.serverTimestamp(),
      });
}

