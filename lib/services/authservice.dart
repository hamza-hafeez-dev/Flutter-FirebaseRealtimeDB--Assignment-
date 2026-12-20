import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  final FirebaseAuth auth = FirebaseAuth.instance;

  // Its Check The User is Current Login or Not :

  Stream<User?> get authChanges => auth.authStateChanges();
  User? get currentUser => auth.currentUser;

  // Function to SignUp With Email & Password :
  Future<void> signUpWithEmail(String email, String password) {
    return auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  // Function to login With Email & Password :
  Future<void> signInWithEmail(String email, String password) {
    return auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  // Function to Login With Google :
  Future<void> signInWithGoogle() async {
    final provider = GoogleAuthProvider();

    if (kIsWeb) {
      // Used For Chrome PopUp Window :
      await auth.signInWithPopup(provider);
    } else {
      // used for Native Android & IOS :
      await auth.signInWithProvider(provider);
    }
  }

  // Function For SignOut :
  Future<void> signOut() => auth.signOut();
}
