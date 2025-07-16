import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static FirebaseAuth auth = FirebaseAuth.instance;
  static FirebaseFirestore firestore = FirebaseFirestore.instance;
  static User get user => auth.currentUser!;

  // for login
  Future<String?> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      await auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      return null; // Success
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return 'An unknown error occurred';
    }
  }

  /// 🔚 Logout
  static Future<void> signOut() async {
    await auth.signOut();
  }

  // for sign Up
  Future<String?> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      await auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      return null; // success, no error message
    } on FirebaseAuthException catch (e) {
      return e.message; // return Firebase error message
    } catch (e) {
      return 'An unknown error occurred';
    }
  }

  // // for fetching leaders list

  // Future<List<LeaderModel>> fetchLeaders() async {
  //   final snapshot = await firestore.collection('leaders').get();
  //   return snapshot.docs
  //       .map((doc) => LeaderModel.fromMap(doc.data(), doc.id))
  //       .toList();
  // }
}
