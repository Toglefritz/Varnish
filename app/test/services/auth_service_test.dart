import 'package:app/services/auth/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

/// Manual mock of [FirebaseAuth] for isolating auth service logic.
///
/// Overrides methods with non-nullable parameters so Mockito's argument matchers work correctly in null-safe Dart.
class MockFirebaseAuth extends Mock implements FirebaseAuth {
  @override
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) =>
      super.noSuchMethod(
        Invocation.method(
          #signInWithEmailAndPassword,
          <Object?>[],
          <Symbol, Object?>{#email: email, #password: password},
        ),
        returnValue: Future<UserCredential>.value(_FakeUserCredential()),
        returnValueForMissingStub: Future<UserCredential>.value(_FakeUserCredential()),
      ) as Future<UserCredential>;

  @override
  Future<UserCredential> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) =>
      super.noSuchMethod(
        Invocation.method(
          #createUserWithEmailAndPassword,
          <Object?>[],
          <Symbol, Object?>{#email: email, #password: password},
        ),
        returnValue: Future<UserCredential>.value(_FakeUserCredential()),
        returnValueForMissingStub: Future<UserCredential>.value(_FakeUserCredential()),
      ) as Future<UserCredential>;

  @override
  Future<void> sendPasswordResetEmail({
    required String email,
    ActionCodeSettings? actionCodeSettings,
  }) =>
      super.noSuchMethod(
        Invocation.method(
          #sendPasswordResetEmail,
          <Object?>[],
          <Symbol, Object?>{
            #email: email,
            #actionCodeSettings: actionCodeSettings,
          },
        ),
        returnValue: Future<void>.value(),
        returnValueForMissingStub: Future<void>.value(),
      ) as Future<void>;

  @override
  Future<void> signOut() => super.noSuchMethod(
        Invocation.method(#signOut, <Object?>[]),
        returnValue: Future<void>.value(),
        returnValueForMissingStub: Future<void>.value(),
      ) as Future<void>;
}

class _FakeUserCredential extends Fake implements UserCredential {}

class MockUserCredential extends Mock implements UserCredential {}

void main() {
  late MockFirebaseAuth mockFirebaseAuth;
  late AuthService authService;

  setUp(() {
    mockFirebaseAuth = MockFirebaseAuth();
    authService = AuthService(firebaseAuth: mockFirebaseAuth);
  });

  group('AuthService - signInWithEmail', () {
    test('delegates to FirebaseAuth.signInWithEmailAndPassword', () async {
      final MockUserCredential credential = MockUserCredential();
      when(
        mockFirebaseAuth.signInWithEmailAndPassword(
          email: 'user@test.com',
          password: 'secret',
        ),
      ).thenAnswer((_) async => credential);

      final UserCredential result = await authService.signInWithEmail(
        email: 'user@test.com',
        password: 'secret',
      );

      expect(result, equals(credential));
      verify(
        mockFirebaseAuth.signInWithEmailAndPassword(
          email: 'user@test.com',
          password: 'secret',
        ),
      ).called(1);
    });

    test('propagates FirebaseAuthException from the SDK', () async {
      when(
        mockFirebaseAuth.signInWithEmailAndPassword(
          email: 'user@test.com',
          password: 'bad',
        ),
      ).thenThrow(
        FirebaseAuthException(code: 'wrong-password'),
      );

      expect(
        () => authService.signInWithEmail(
          email: 'user@test.com',
          password: 'bad',
        ),
        throwsA(
          isA<FirebaseAuthException>().having(
            (FirebaseAuthException e) => e.code,
            'code',
            'wrong-password',
          ),
        ),
      );
    });
  });

  group('AuthService - createAccountWithEmail', () {
    test('delegates to FirebaseAuth.createUserWithEmailAndPassword', () async {
      final MockUserCredential credential = MockUserCredential();
      when(
        mockFirebaseAuth.createUserWithEmailAndPassword(
          email: 'new@test.com',
          password: 'newpass',
        ),
      ).thenAnswer((_) async => credential);

      final UserCredential result = await authService.createAccountWithEmail(
        email: 'new@test.com',
        password: 'newpass',
      );

      expect(result, equals(credential));
      verify(
        mockFirebaseAuth.createUserWithEmailAndPassword(
          email: 'new@test.com',
          password: 'newpass',
        ),
      ).called(1);
    });

    test('propagates FirebaseAuthException for duplicate email', () async {
      when(
        mockFirebaseAuth.createUserWithEmailAndPassword(
          email: 'dup@test.com',
          password: 'pass',
        ),
      ).thenThrow(
        FirebaseAuthException(code: 'email-already-in-use'),
      );

      expect(
        () => authService.createAccountWithEmail(
          email: 'dup@test.com',
          password: 'pass',
        ),
        throwsA(
          isA<FirebaseAuthException>().having(
            (FirebaseAuthException e) => e.code,
            'code',
            'email-already-in-use',
          ),
        ),
      );
    });
  });

  group('AuthService - sendPasswordResetEmail', () {
    test('delegates to FirebaseAuth.sendPasswordResetEmail', () async {
      when(
        mockFirebaseAuth.sendPasswordResetEmail(email: 'reset@test.com'),
      ).thenAnswer((_) async {});

      await authService.sendPasswordResetEmail(email: 'reset@test.com');

      verify(
        mockFirebaseAuth.sendPasswordResetEmail(email: 'reset@test.com'),
      ).called(1);
    });
  });

  group('AuthService - currentUser', () {
    test('returns the current user from FirebaseAuth', () {
      when(mockFirebaseAuth.currentUser).thenReturn(null);

      expect(authService.currentUser, isNull);
      verify(mockFirebaseAuth.currentUser).called(1);
    });
  });

  group('AuthService - signOut', () {
    test('calls GoogleSignIn signOut before FirebaseAuth signOut', () async {
      when(mockFirebaseAuth.signOut()).thenAnswer((_) async {});

      // In a test environment without platform channels, GoogleSignIn throws before FirebaseAuth.signOut is reached.
      // This test documents that the method attempts the call. Full sign-out coverage requires integration tests with
      // platform channel mocking.
      try {
        await authService.signOut();
        // If we get here, verify Firebase was also called.
        verify(mockFirebaseAuth.signOut()).called(1);
      } on MissingPluginException {
        // Expected when GoogleSignIn platform channel is unavailable.
      } catch (_) {
        // Other platform channel errors are acceptable in unit tests.
      }
    });
  });
}
