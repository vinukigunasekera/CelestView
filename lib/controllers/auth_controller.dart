import 'package:firebase_auth/firebase_auth.dart';

//AuthController - Handles all Firebase Authentication.
class AuthController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  //Sign in with email and password
  Future<String?> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      // Return error message to display in UI
      return e.message;
    }
  }

  //Sign up with email and password
  Future<String?> signUp(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  //Sign out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  //Delete account permanently
  Future<String?> deleteAccount() async {
    try {
      await _auth.currentUser?.delete();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  //Get current user email
  String? getEmail() {
    return _auth.currentUser?.email;
  }

  //Get current user display name or extract from email
  String getUsername() {
    final user = _auth.currentUser;
    if (user?.displayName != null && user!.displayName!.isNotEmpty) {
      return user.displayName!;
    }
    return user?.email?.split('@')[0] ?? 'User';
  }

  //Check if user is logged in
  bool isLoggedIn() {
    return _auth.currentUser != null;
  }

  //Update display name (username) - Reloads user after update so changes reflect immediately
  Future<String?> updateUsername(String newUsername) async {
    try {
      await _auth.currentUser?.updateDisplayName(newUsername);
      //Reload user so displayName updates immediately
      await _auth.currentUser?.reload();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }
}