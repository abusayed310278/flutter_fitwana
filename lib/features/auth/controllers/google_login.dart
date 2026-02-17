import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleLogin {
  Future<User?> signInWithGoogle() async {
    final FirebaseAuth auth = FirebaseAuth.instance;
    final GoogleSignIn googleSignIn = GoogleSignIn.instance;

    try {
      // Initialize GoogleSignIn (required in v7.x)
      await googleSignIn.initialize();

      // Interactive sign-in
      final GoogleSignInAccount googleUser = await googleSignIn.authenticate();

      // Get ID token
      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      // Firebase credential
      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // Sign in with Firebase
      final UserCredential userCredential =
      await auth.signInWithCredential(credential);

      return userCredential.user; // ✅ return Firebase user
    } on FirebaseAuthException catch (e) {
      throw Exception("Firebase Auth Error: ${e.message}");
    } catch (e, stack) {
      print("Google Sign-In Exception: $e\n$stack");
      throw Exception("Google Sign-In Error: $e");
    }
  }
}
