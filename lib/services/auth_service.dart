import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static Future<bool> checkUserVerified() async {
    final user = FirebaseAuth.instance.currentUser!;
    await user.reload();
    return user.emailVerified;
  }

  static Future<void> sendVerificationEmail() async {
    await FirebaseAuth.instance.currentUser!.sendEmailVerification();
  }

  static Future<void> createUser({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      if (credential.user != null) {
        credential.user!.sendEmailVerification();
      }
      await FirebaseAuth.instance.currentUser!.updateDisplayName(name);
      await sendVerificationEmail();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
  }

  static Future<void> signIn({
    required String email,
    required String password,
  }) async {

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
  }

  static Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'invalid-email') {
        print('The email address is badly formatted.');
      }
    } catch (e) {
      print(e.toString());
    }
  }
}
