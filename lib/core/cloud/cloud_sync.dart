import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// The partial backend: a thin copy of the local data in Cloud Firestore.
///
/// Layout in Firestore:  users/{uid}/{collection}/{id}
///
/// SQLite stays the source of truth, so the app works offline. If nobody is
/// signed in, or the network fails, every method quietly does nothing.
class CloudSync {
  CloudSync(this._firestore, this._auth);

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  CollectionReference<Map<String, dynamic>>? _collection(String name) {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _firestore.collection('users').doc(uid).collection(name);
  }

  Future<void> push(
    String collection,
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      await _collection(collection)?.doc(id).set(data);
    } catch (e) {
      debugPrint('Cloud push failed ($collection/$id): $e');
    }
  }

  Future<void> remove(String collection, String id) async {
    try {
      await _collection(collection)?.doc(id).delete();
    } catch (e) {
      debugPrint('Cloud delete failed ($collection/$id): $e');
    }
  }

  /// Every document of the collection for the signed-in user.
  Future<List<Map<String, dynamic>>> pullAll(String collection) async {
    try {
      final snapshot = await _collection(collection)?.get();
      if (snapshot == null) return [];
      return [for (final doc in snapshot.docs) doc.data()];
    } catch (e) {
      debugPrint('Cloud pull failed ($collection): $e');
      return [];
    }
  }
}