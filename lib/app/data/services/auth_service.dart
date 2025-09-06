import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:spora_coffee/app/data/models/user_model.dart';

enum LoginResult { success, userNotFound, emailNotVerified, wrongPassword, unknownError }
enum RegisterResult { success, emailAlreadyInUse, weakPassword, unknownError }
enum GoogleSignInResult { success, cancelled, unknownError }

class AuthService extends GetxService {
  final firebase.FirebaseAuth _firebaseAuth = firebase.FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  final Rxn<User> _user = Rxn<User>();
  User? get user => _user.value;
  bool get isLoggedIn => _user.value != null;

  @override
  void onInit() {
    super.onInit();
    // Listen to auth state changes
    _firebaseAuth.authStateChanges().listen((firebase.User? firebaseUser) {
      if (firebaseUser == null) {
        _user.value = null;
      } else {
        _user.value = User(
          id: firebaseUser.uid,
          name: firebaseUser.displayName ?? firebaseUser.email ?? 'User',
          email: firebaseUser.email!,
          role: UserRole.user, // Default role
          isEmailVerified: firebaseUser.emailVerified,
        );
      }
    });
  }

  Future<LoginResult> login(String email, String password) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user != null) {
        if (!credential.user!.emailVerified) {
          return LoginResult.emailNotVerified;
        }
        return LoginResult.success;
      }
      return LoginResult.unknownError;
    } on firebase.FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found' || e.code == 'invalid-credential' || e.code == 'wrong-password') {
        return LoginResult.userNotFound;
      }
      return LoginResult.unknownError;
    } catch (e) {
      return LoginResult.unknownError;
    }
  }

  Future<RegisterResult> register(String email, String password) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await credential.user?.sendEmailVerification();
      return RegisterResult.success;
    } on firebase.FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return RegisterResult.weakPassword;
      } else if (e.code == 'email-already-in-use') {
        return RegisterResult.emailAlreadyInUse;
      }
      return RegisterResult.unknownError;
    } catch (e) {
      return RegisterResult.unknownError;
    }
  }

  Future<bool> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return true;
    } catch (e) {
      return true;
    }
  }

  Future<GoogleSignInResult> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        return GoogleSignInResult.cancelled;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final firebase.AuthCredential credential = firebase.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await _firebaseAuth.signInWithCredential(credential);
      return GoogleSignInResult.success;
    } catch (e) {
      return GoogleSignInResult.unknownError;
    }
  }

  Future<void> logout() async {
    await _googleSignIn.signOut();
    await _firebaseAuth.signOut();
  }
}
