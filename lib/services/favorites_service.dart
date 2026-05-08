import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FavoritesService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Returns current user ID
  String? get _userId => _auth.currentUser?.uid;

  /// Add a song to favorites
  Future<void> addFavorite({
    required String songName,
    required String artistName,
    required String imageUrl,
  }) async {
    if (_userId == null) return;

    await _firestore
        .collection('users')
        .doc(_userId)
        .collection('favorites')
        .add({
      'songName': songName,
      'artistName': artistName,
      'imageUrl': imageUrl,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  /// Fetch all favorite songs
  Stream<QuerySnapshot> getFavorites() {
    if (_userId == null) {
      return const Stream.empty();
    }

    return _firestore
        .collection('users')
        .doc(_userId)
        .collection('favorites')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  /// Remove favorite song
  Future<void> removeFavorite(String documentId) async {
    if (_userId == null) return;

    await _firestore
        .collection('users')
        .doc(_userId)
        .collection('favorites')
        .doc(documentId)
        .delete();
  }
}