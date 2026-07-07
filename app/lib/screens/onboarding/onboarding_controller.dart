import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../services/auth/auth_service.dart';
import '../create_account/create_account_route.dart';
import '../home/home_route.dart';
import 'onboarding_route.dart';
import 'onboarding_view.dart';

/// Manages authentication logic and form state for the login screen.
///
/// This controller owns the email/password form state, handles sign-in attempts, and navigates to the home screen on
/// success. Error messages are surfaced through [errorMessage] for the view to display.
class OnboardingController extends State<OnboardingRoute> {
  /// Text controller for the email input field.
  final TextEditingController emailController = TextEditingController();

  /// Text controller for the password input field.
  final TextEditingController passwordController = TextEditingController();

  /// Whether the password field content is obscured.
  ///
  /// By default, content entered into the password field will be obscured. However, the use can choose to toggle
  /// viewing the password field entry in plain text. This boolean determines if the password field entry is obscured or
  /// if it is visible.
  bool obscurePassword = true;

  /// Whether the "remember me" checkbox is checked.
  bool rememberMe = true;

  /// Whether a sign-in operation is currently in progress.
  bool isLoading = false;

  /// Current error message to display, or null when no error is active.
  String? errorMessage;

  /// Convenience accessor for the auth service passed through the route.
  AuthService get _authService => widget.authService;

  /// Toggles visibility of the password field.
  void togglePasswordVisibility() {
    setState(() {
      obscurePassword = !obscurePassword;
    });
  }

  /// Toggles the "remember me" checkbox state.
  void toggleRememberMe({bool? value}) {
    setState(() {
      rememberMe = value ?? !rememberMe;
    });
  }

  /// Attempts email/password sign-in using the current form values.
  ///
  /// On success, replaces the current route with the home screen. On failure, sets [errorMessage] for the view to
  /// display.
  Future<void> signInWithEmail() async {
    final String email = emailController.text.trim();
    final String password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      setState(() {
        errorMessage = 'Please enter both email and password.';
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      await _authService.signInWithEmail(email: email, password: password);
      if (!mounted) return;

      await _navigateToHome();
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = _mapFirebaseError(e.code);
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  /// Initiates the Google Sign-In flow.
  ///
  /// On success, replaces the current route with the home screen. If the user cancels the flow, no action is taken.
  Future<void> signInWithGoogle() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final UserCredential? credential = await _authService.signInWithGoogle();
      if (!mounted) return;

      if (credential != null) {
        await _navigateToHome();
      }
    } on FirebaseAuthException catch (e) {
      setState(() {
        errorMessage = _mapFirebaseError(e.code);
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  /// Navigates to the home screen, replacing the login route so the user cannot navigate back to it with the system
  /// back gesture.
  Future<void> _navigateToHome() async {
    await Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(
        builder: (_) => const HomeRoute(),
      ),
    );
  }

  /// Navigates to the create account screen.
  Future<void> navigateToCreateAccount() async {
    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => CreateAccountRoute(
          authService: _authService,
        ),
      ),
    );
  }

  /// Maps Firebase Auth error codes to user-facing messages.
  String _mapFirebaseError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'invalid-credential':
        return 'Invalid email or password.';
      default:
        return 'Sign-in failed. Please try again.';
    }
  }

  @override
  Widget build(BuildContext context) => OnboardingView(this);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    
    super.dispose();
  }
}
