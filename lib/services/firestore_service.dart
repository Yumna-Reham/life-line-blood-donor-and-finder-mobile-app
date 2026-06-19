import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/donor_model.dart';
import '../models/request_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addEmergencyRequest(EmergencyRequest request) {
    return _firestore.collection('requests').add(request.toJson());
  }


  Future<void> addDonor(DonorModel donor) {
    return _firestore.collection('donors').doc(donor.uid).set(donor.toJson());
  }

  Future<void> addUser(DonorModel donor) {
    return _firestore.collection('users').doc(donor.uid).set(donor.toJson());
  }

  Future<void> updateDonorProfile(String uid, Map<String, dynamic> data) {
    return _firestore.collection('donors').doc(uid).update({
      ...data,
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }

  Future<void> updateUserProfile(String uid, Map<String, dynamic> data) {
    return _firestore.collection('users').doc(uid).update({
      ...data,
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }

  Future<void> deleteDonor(String uid) {
    return _firestore.collection('donors').doc(uid).delete();
  }

  Future<void> deleteUser(String uid) {
    return _firestore.collection('users').doc(uid).delete();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> streamDonors({
    String? bloodGroup,
    String? city,
  }) {
    Query<Map<String, dynamic>> query = _firestore.collection('donors');

    if (bloodGroup != null && bloodGroup.isNotEmpty) {
      query = query.where('bloodGroup', isEqualTo: bloodGroup);
    }

    return query.snapshots();
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> streamDonor(String uid) {
    return _firestore.collection('donors').doc(uid).snapshots();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> streamRequests() {
    return _firestore
        .collection('requests')
        .orderBy('requestedAt', descending: true)
        .snapshots();
  }
}
