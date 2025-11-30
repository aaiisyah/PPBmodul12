import 'package:cloud_firestore/cloud_firestore.dart';

class UserController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collectionName = 'users';

  // StreamUsers() - Mengambil semua data users secara real-time (Stream)
  Stream<QuerySnapshot> streamUsers() {
    return _firestore.collection(collectionName).snapshots();
  }

  // createUsers() - Menambahkan data users ke dalam database
  Future<void> createUser({
    required String name,
    required String description,
  }) async {
    try {
      await _firestore.collection(collectionName).add({
        'name': name,
        'description': description,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print('Error creating user: $e');
      rethrow;
    }
  }

  // Fungsi tambahan untuk update (opsional)
  Future<void> updateUser({
    required String docId,
    required String name,
    required String description,
  }) async {
    try {
      await _firestore.collection(collectionName).doc(docId).update({
        'name': name,
        'description': description,
      });
    } catch (e) {
      print('Error updating user: $e');
      rethrow;
    }
  }

  // Fungsi tambahan untuk delete (opsional)
  Future<void> deleteUser(String docId) async {
    try {
      await _firestore.collection(collectionName).doc(docId).delete();
    } catch (e) {
      print('Error deleting user: $e');
      rethrow;
    }
  }
}