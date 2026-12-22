import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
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

    // Native Android & IOS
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

  // Function For SignIn With Phone Number & OTP :
  Future<void> sendOtp({
    required String phoneNumber,
    required void Function(String verificationId, int? resendToken) onCodeSent,
    required void Function(String message) onError,
    required void Function() onAutoVerified,
    int? resendToken,
  }) async {
    await auth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      timeout: const Duration(seconds: 60),
      forceResendingToken: resendToken,
      verificationCompleted: (PhoneAuthCredential credential) async {
        try {
          await auth.signInWithCredential(credential);
          onAutoVerified();
        } on FirebaseAuthException catch (e) {
          onError(phoneErrorMessage(e.code));
        }
      },
      verificationFailed: (FirebaseAuthException e) {
        debugPrint('PHONE ERROR: ${e.code} | ${e.message}');
        onError('${phoneErrorMessage(e.code)}\n(${e.message})');
      },

      codeSent: (String verificationId, int? token) {
        onCodeSent(verificationId, token);
      },
      codeAutoRetrievalTimeout: (String verificationId) {},
    );
  }

  Future<void> verifyOtp(String verificationId, String smsCode) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode.trim(),
    );
    await auth.signInWithCredential(credential);
  }

  String phoneErrorMessage(String code) {
    switch (code) {
      case 'invalid-phone-number':
        return 'Phone number ka format galat hai';
      case 'too-many-requests':
        return 'Bohot koshishein hogayin, thori der baad try karo';
      case 'quota-exceeded':
        return 'SMS ki limit khatam ho gayi';
      case 'operation-not-allowed':
        return 'Console mein Phone sign-in enable nahi hai';
      case 'invalid-verification-code':
        return 'Code galat hai';
      case 'session-expired':
        return 'Code expire ho gaya, dobara bhejo';
      case 'network-request-failed':
        return 'Internet check karo';
      case 'operation-not-allowed':
        return 'Phone login allowed nahi (provider/region check karo)';
      default:
        return 'Phone login fail: $code';
    }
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
