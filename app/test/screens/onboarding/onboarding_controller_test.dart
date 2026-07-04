import 'package:app/l10n/app_localizations.dart';
import 'package:app/screens/onboarding/onboarding_route.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../mocks/mock_auth_service.dart';

void main() {
  late MockAuthService mockAuthService;

  setUp(() {
    mockAuthService = MockAuthService();
  });

  /// Pumps the [OnboardingRoute] inside a MaterialApp with localization delegates so [AppLocalizations.of] resolves
  /// correctly.
  Future<void> pumpOnboarding(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: OnboardingRoute(authService: mockAuthService),
      ),
    );
    await tester.pumpAndSettle();
  }

  group('OnboardingController - signInWithEmail', () {
    testWidgets(
      'shows error when email or password is empty',
      (WidgetTester tester) async {
        await pumpOnboarding(tester);

        // Tap the login button without entering anything.
        final Finder loginButton = find.byType(FilledButton);
        await tester.tap(loginButton);
        await tester.pump();

        expect(
          find.text('Please enter both email and password.'),
          findsOneWidget,
        );

        // Auth service should never have been called.
        expect(mockAuthService.signInWithEmailCalls, isEmpty);
      },
    );

    testWidgets(
      'calls auth service with trimmed email and password on valid input',
      (WidgetTester tester) async {
        mockAuthService.stubSignInWithEmail(FakeUserCredential());

        await pumpOnboarding(tester);

        // Enter credentials with leading/trailing spaces on email.
        await tester.enterText(
          find.byType(TextField).first,
          '  user@example.com  ',
        );
        await tester.enterText(
          find.byType(TextField).last,
          'password123',
        );
        await tester.pump();

        // Tap the login button.
        final Finder loginButton = find.byType(FilledButton);
        await tester.tap(loginButton);
        await tester.pumpAndSettle();

        expect(mockAuthService.signInWithEmailCalls.length, 1);
        expect(
          mockAuthService.signInWithEmailCalls.first.email,
          'user@example.com',
        );
        expect(
          mockAuthService.signInWithEmailCalls.first.password,
          'password123',
        );
      },
    );

    testWidgets(
      'sets isLoading true during sign-in and false after completion',
      (WidgetTester tester) async {
        mockAuthService.stubSignInWithEmailDelayed(
          FakeUserCredential(),
          const Duration(milliseconds: 100),
        );

        await pumpOnboarding(tester);

        await tester.enterText(find.byType(TextField).first, 'a@b.com');
        await tester.enterText(find.byType(TextField).last, 'pass');
        await tester.pump();

        await tester.tap(find.byType(FilledButton));
        await tester.pump();

        // While loading, the button should show a progress indicator.
        expect(find.byType(CircularProgressIndicator), findsOneWidget);

        // Let the future complete.
        await tester.pumpAndSettle();

        // After completion, the progress indicator should be gone.
        expect(find.byType(CircularProgressIndicator), findsNothing);
      },
    );

    testWidgets(
      'maps FirebaseAuthException codes to user-facing error messages',
      (WidgetTester tester) async {
        mockAuthService.stubSignInWithEmailThrows(
          FirebaseAuthException(code: 'wrong-password'),
        );

        await pumpOnboarding(tester);

        await tester.enterText(find.byType(TextField).first, 'a@b.com');
        await tester.enterText(find.byType(TextField).last, 'wrong');
        await tester.pump();

        await tester.tap(find.byType(FilledButton));
        await tester.pump();

        expect(find.text('Incorrect password.'), findsOneWidget);
      },
    );

    testWidgets(
      'displays generic error for unrecognized Firebase error codes',
      (WidgetTester tester) async {
        mockAuthService.stubSignInWithEmailThrows(
          FirebaseAuthException(code: 'some-unknown-code'),
        );

        await pumpOnboarding(tester);

        await tester.enterText(find.byType(TextField).first, 'a@b.com');
        await tester.enterText(find.byType(TextField).last, 'pass');
        await tester.pump();

        await tester.tap(find.byType(FilledButton));
        await tester.pump();

        expect(
          find.text('Sign-in failed. Please try again.'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'clears previous error message on new sign-in attempt',
      (WidgetTester tester) async {
        // First attempt fails.
        mockAuthService.stubSignInWithEmailThrows(
          FirebaseAuthException(code: 'wrong-password'),
        );

        await pumpOnboarding(tester);

        await tester.enterText(find.byType(TextField).first, 'a@b.com');
        await tester.enterText(find.byType(TextField).last, 'wrong');
        await tester.pump();
        await tester.tap(find.byType(FilledButton));
        await tester.pump();

        expect(find.text('Incorrect password.'), findsOneWidget);

        // Second attempt succeeds.
        mockAuthService.stubSignInWithEmail(FakeUserCredential());

        await tester.tap(find.byType(FilledButton));
        await tester.pump();

        // The old error should be cleared immediately.
        expect(find.text('Incorrect password.'), findsNothing);
      },
    );
  });

  group('OnboardingController - signInWithGoogle', () {
    testWidgets(
      'calls auth service signInWithGoogle',
      (WidgetTester tester) async {
        mockAuthService.stubSignInWithGoogle(FakeUserCredential());

        await pumpOnboarding(tester);

        // Scroll down so the Google button is visible.
        await tester.drag(
          find.byType(SingleChildScrollView),
          const Offset(0, -200),
        );
        await tester.pumpAndSettle();

        final Finder googleButton = find.byType(OutlinedButton);
        await tester.tap(googleButton);
        await tester.pumpAndSettle();

        expect(mockAuthService.signInWithGoogleCallCount, 1);
      },
    );

    testWidgets(
      'does not navigate when signInWithGoogle returns null',
      (WidgetTester tester) async {
        mockAuthService.stubSignInWithGoogle(null);

        await pumpOnboarding(tester);

        // Scroll down so the Google button is visible.
        await tester.drag(
          find.byType(SingleChildScrollView),
          const Offset(0, -200),
        );
        await tester.pumpAndSettle();

        final Finder googleButton = find.byType(OutlinedButton);
        await tester.tap(googleButton);
        await tester.pumpAndSettle();

        // We should still be on the onboarding screen.
        expect(find.byType(OnboardingRoute), findsOneWidget);
      },
    );

    testWidgets(
      'shows error message when Google sign-in throws FirebaseAuthException',
      (WidgetTester tester) async {
        mockAuthService.stubSignInWithGoogleThrows(
          FirebaseAuthException(code: 'user-disabled'),
        );

        await pumpOnboarding(tester);

        // Scroll down so the Google button is visible.
        await tester.drag(
          find.byType(SingleChildScrollView),
          const Offset(0, -200),
        );
        await tester.pumpAndSettle();

        final Finder googleButton = find.byType(OutlinedButton);
        await tester.tap(googleButton);
        await tester.pump();

        expect(
          find.text('This account has been disabled.'),
          findsOneWidget,
        );
      },
    );
  });

  group('OnboardingController - form state', () {
    testWidgets(
      'togglePasswordVisibility switches obscureText on the password field',
      (WidgetTester tester) async {
        await pumpOnboarding(tester);

        // Find the password TextField (second one).
        final Finder passwordField = find.byType(TextField).last;

        // Initially obscured.
        TextField passwordWidget = tester.widget<TextField>(passwordField);
        expect(passwordWidget.obscureText, isTrue);

        // Tap the visibility toggle (the IconButton inside the password field).
        final Finder visibilityToggle = find.byType(IconButton);
        await tester.tap(visibilityToggle);
        await tester.pump();

        // Now visible.
        passwordWidget = tester.widget<TextField>(passwordField);
        expect(passwordWidget.obscureText, isFalse);

        // Tap again to re-obscure.
        await tester.tap(visibilityToggle);
        await tester.pump();

        passwordWidget = tester.widget<TextField>(passwordField);
        expect(passwordWidget.obscureText, isTrue);
      },
    );

    testWidgets(
      'toggleRememberMe updates checkbox state',
      (WidgetTester tester) async {
        await pumpOnboarding(tester);

        final Finder checkbox = find.byType(Checkbox);

        // Default is true.
        Checkbox checkboxWidget = tester.widget<Checkbox>(checkbox);
        expect(checkboxWidget.value, isTrue);

        // Tap to uncheck.
        await tester.tap(checkbox);
        await tester.pump();

        checkboxWidget = tester.widget<Checkbox>(checkbox);
        expect(checkboxWidget.value, isFalse);

        // Tap to recheck.
        await tester.tap(checkbox);
        await tester.pump();

        checkboxWidget = tester.widget<Checkbox>(checkbox);
        expect(checkboxWidget.value, isTrue);
      },
    );
  });
}
