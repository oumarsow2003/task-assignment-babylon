import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  AuthService._();
  static final instance = AuthService._();

  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  Future<UserCredential> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    await cred.user!.updateDisplayName(fullName.trim());

    await _db.collection('users').doc(cred.user!.uid).set({
      'fullName': fullName.trim(),
      'email': email.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    return cred;
  }

  Future<UserCredential> login({
    required String email,
    required String password,
  }) {
    return _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<String?> getFullName(String uid) async {
    try {
      final snap = await _db.collection('users').doc(uid).get();
      if (snap.exists) {
        final data = snap.data();
        final name = data?['fullName'] as String?;
        if (name != null && name.trim().isNotEmpty) return name;
      }
    } catch (_) {}
    return _auth.currentUser?.displayName;
  }

  Future<void> logout() => _auth.signOut();
}
