import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  bool googleReady = false;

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
    if (kIsWeb) {
      // Used For Chrome PopUp Window :
      await auth.signInWithPopup(GoogleAuthProvider());
      return;
    }

    // Native Android & IOS : phone ka apna account chunne wala sheet
    if (!googleReady) {
      await GoogleSignIn.instance.initialize();
      googleReady = true;
    }

    final googleUser = await GoogleSignIn.instance.authenticate();
    final credential = GoogleAuthProvider.credential(
      idToken: googleUser.authentication.idToken,
    );
    await auth.signInWithCredential(credential);
  }

  // Function For SignOut :
  Future<void> signOut() async {
    if (!kIsWeb) {
      try {
        await GoogleSignIn.instance.signOut();
      } catch (_) {}
    }
    await auth.signOut();
  }
}
