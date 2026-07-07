import 'package:app/services/auth/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Manual mock of [AuthService] for use in tests.
///
/// Uses a callback-based approach rather than Mockito matchers to avoid the null-safety issues with `anyNamed` on
/// non-nullable parameters. Tests configure behavior through the stub methods and verify calls by inspecting
/// [signInWithEmailCalls] and `signInWithGoogleCalls`.
class MockAuthService implements AuthService {
  /// Records of all [signInWithEmail] calls as (email, password) pairs.
  final List<({String email, String password})> signInWithEmailCalls = <({String email, String password})>[];

  /// Records of all [signInWithGoogle] calls.
  int signInWithGoogleCallCount = 0;

  Future<UserCredential> Function(String email, String password)? _signInWithEmailHandler;

  Future<UserCredential?> Function()? _signInWithGoogleHandler;

  /// Stubs [signInWithEmail] to return [credential] for any input.
  void stubSignInWithEmail(UserCredential credential) {
    _signInWithEmailHandler = (_, __) async => credential;
  }

  /// Stubs [signInWithEmail] to return [credential] after [delay].
  void stubSignInWithEmailDelayed(
    UserCredential credential,
    Duration delay,
  ) {
    _signInWithEmailHandler = (_, __) => Future<UserCredential>.delayed(delay, () => credential);
  }

  /// Stubs [signInWithEmail] to throw [exception] for any input.
  void stubSignInWithEmailThrows(Exception exception) {
    _signInWithEmailHandler = (_, __) => throw exception;
  }

  /// Stubs [signInWithGoogle] to return [credential].
  void stubSignInWithGoogle(UserCredential? credential) {
    _signInWithGoogleHandler = () async => credential;
  }

  /// Stubs [signInWithGoogle] to throw [exception].
  void stubSignInWithGoogleThrows(Exception exception) {
    _signInWithGoogleHandler = () => throw exception;
  }

  @override
  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) {
    signInWithEmailCalls.add((email: email, password: password));
    if (_signInWithEmailHandler != null) {
      return _signInWithEmailHandler!(email, password);
    }
    throw StateError('signInWithEmail not stubbed');
  }

  @override
  Future<UserCredential?> signInWithGoogle() {
    signInWithGoogleCallCount++;
    if (_signInWithGoogleHandler != null) {
      return _signInWithGoogleHandler!();
    }
    throw StateError('signInWithGoogle not stubbed');
  }

  @override
  Future<UserCredential> createAccountWithEmail({
    required String email,
    required String password,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) {
    throw UnimplementedError();
  }

  @override
  Future<void> signOut() {
    throw UnimplementedError();
  }

  @override
  User? get currentUser => null;

  @override
  Stream<User?> get authStateChanges => const Stream<User?>.empty();
}

/// Fake [UserCredential] used as a return value in tests.
class FakeUserCredential implements UserCredential {
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}
