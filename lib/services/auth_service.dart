import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  Future<void> signUp(String email, String password) async {
    final result = await _auth.createUserWithEmailAndPassword(
        email: email, password: password);
    await _createUserDocs(result.user!);
  }

  Future<void> logIn(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(
        email: email, password: password);
    await _createUserDocs(result.user!); // docs missing hon to ban jayein
  }

  Future<void> resetPassword(String email) =>
      _auth.sendPasswordResetEmail(email: email);

  /// false = user ne cancel kiya
  Future<bool> signInWithGoogle() async {
    try {
      final account = await GoogleSignIn.instance.authenticate();
      final credential = GoogleAuthProvider.credential(
          idToken: account.authentication.idToken);
      final result = await _auth.signInWithCredential(credential);
      await _createUserDocs(result.user!);
      return true;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return false;
      rethrow;
    }
  }

  Future<void> _createUserDocs(User user) async {
    final userRef = _db.collection('users').doc(user.uid);
    if ((await userRef.get()).exists) return; // purana data safe

    final batch = _db.batch();
    batch.set(userRef, {
      'name': user.displayName ?? '',
      'email': user.email,
      'createdAt': FieldValue.serverTimestamp(),
      'baselineDone': false,
      'reminderTime': null,
    });
    batch.set(userRef.collection('progress').doc('summary'), {
      'radar': null,
      'xp': 0,
      'spentXp': 0,
      'level': 1,
      'globalStreak': 0,
      'lastPracticeDate': null,
    });
    await batch.commit();
  }
}