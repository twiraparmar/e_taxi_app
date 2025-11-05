import 'package:avees/utils/logger.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService {
  static Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      final GoogleSignInAuthentication? googleAuth =
          await googleUser?.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );

      return await signInWithCredential(credential);
    } catch (e) {
      Log().e("signInWithGoogle exception $e");
    }
    return null;
  }

  static Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required PhoneVerificationCompleted verificationCompleted,
    required PhoneVerificationFailed verificationFailed,
    required PhoneCodeSent codeSent,
    int? forceResendingToken,
  }) async {
    return await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: verificationCompleted,
      verificationFailed: verificationFailed,
      codeSent: codeSent,
      codeAutoRetrievalTimeout: (String verificationId) {},
      timeout: Duration(seconds: 100),
      forceResendingToken: forceResendingToken,
    );
  }

  static Future<UserCredential?> signInWithPhoneNumber(
      String verificationId, String otp) async {
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: otp,
    );
    try {
      return await signInWithCredential(credential);
    } catch (e) {
      Log().e("signInWithPhoneNumber exception $e");
    }
    return null;
  }

  static Future<UserCredential?> signInWithCredential(
      AuthCredential credential) async {
    try {
      return await FirebaseAuth.instance.signInWithCredential(credential);
    } catch (e) {
      Log().e("signInWithCredential exception $e");
    }
    return null;
  }

  static Future<bool> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      return true;
    } catch (e) {
      Log().e("signInWithGoogle exception $e");
      return false;
    }
  }
}
