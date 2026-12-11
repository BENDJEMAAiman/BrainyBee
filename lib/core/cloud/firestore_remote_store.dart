import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:mobile_app_project/core/cloud/remote_store.dart';

/// The Firebase version of [RemoteStore].
///
/// Layout in Firestore:  users/{uid}/{collection}/{id}
class FirestoreRemoteStore implements RemoteStore {
  FirestoreRemoteStore(this._firestore, this._auth);

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  CollectionReference<Map<String, dynamic>>? _collection(String name) {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _firestore.collection('users').doc(uid).collection(name);
  }

  @override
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

  @override
  Future<void> remove(String collection, String id) async {
    try {
      await _collection(collection)?.doc(id).delete();
    } catch (e) {
      debugPrint('Cloud delete failed ($collection/$id): $e');
    }
  }

  @override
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