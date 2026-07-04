import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// Coordinates authentication operations against Firebase Auth.
///
/// This service wraps the Firebase Auth SDK and Google Sign-In plugin, exposing a focused interface for the operations
/// this app requires. It does not hold UI state; controllers consume it and manage their own loading/error states.
class AuthService {
  /// Creates an auth service backed by the provided [FirebaseAuth] instance.
  ///
  /// Accepts an optional [GoogleSignIn] instance for testing. When omitted, a default instance is created.
  AuthService({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn();

  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  /// The currently authenticated user, or null if signed out.
  User? get currentUser => _firebaseAuth.currentUser;

  /// A stream that emits whenever the authentication state changes.
  ///
  /// Useful for gating navigation at the app level. Emits null when the user signs out.
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  /// Signs in with an email and password credential.
  ///
  /// Throws [FirebaseAuthException] on failure. Callers are responsible for mapping exception codes to user-facing
  /// messages.
  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final UserCredential credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential;
  }

  /// Creates a new account with an email and password credential.
  ///
  /// Throws [FirebaseAuthException] on failure (e.g. email already in use).
  Future<UserCredential> createAccountWithEmail({
    required String email,
    required String password,
  }) async {
    final UserCredential credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential;
  }

  /// Initiates the Google Sign-In flow and authenticates with Firebase.
  ///
  /// Returns null if the user cancels the Google sign-in prompt. Throws [FirebaseAuthException] if the Firebase
  /// authentication step fails.
  Future<UserCredential?> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) {
      return null;
    }

    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    final OAuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);
    return userCredential;
  }

  /// Sends a password reset email to the provided address.
  ///
  /// Does not throw if the email is not registered, matching Firebase's default behavior to avoid leaking account
  /// existence.
  Future<void> sendPasswordResetEmail({required String email}) async {
    await _firebaseAuth.sendPasswordResetEmail(email: email);
  }

  /// Signs out from both Firebase Auth and Google Sign-In.
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _firebaseAuth.signOut();
  }
}
