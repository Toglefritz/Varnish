import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../services/auth/auth_service.dart';
import '../home/home_route.dart';
import 'create_account_route.dart';
import 'create_account_view.dart';

/// Manages form state and account creation logic for the sign-up screen.
///
/// This controller validates that passwords match, calls the auth service to create the account, and navigates to the
/// home screen on success. Errors are surfaced through [errorMessage] for the view to display.
class CreateAccountController extends State<CreateAccountRoute> {
  /// Text controller for the email input field.
  final TextEditingController emailController = TextEditingController();

  /// Text controller for the password input field.
  final TextEditingController passwordController = TextEditingController();

  /// Text controller for the confirm password input field.
  final TextEditingController confirmPasswordController = TextEditingController();

  /// Whether the password field content is obscured.
  bool obscurePassword = true;

  /// Whether the confirm password field content is obscured.
  bool obscureConfirmPassword = true;

  /// Whether a creation operation is currently in progress.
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

  /// Toggles visibility of the confirm password field.
  void toggleConfirmPasswordVisibility() {
    setState(() {
      obscureConfirmPassword = !obscureConfirmPassword;
    });
  }

  /// Attempts to create a new account using the current form values.
  ///
  /// Validates that all fields are filled and passwords match before calling the auth service. On success, replaces the
  /// navigation stack with the home screen. On failure, sets [errorMessage] for the view.
  Future<void> createAccount() async {
    // Get the values from the form fields
    final String email = emailController.text.trim();
    final String password = passwordController.text;
    final String confirmPassword = confirmPasswordController.text;

    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      setState(() {
        errorMessage = 'Please fill in all fields.';
      });

      return;
    }

    if (password != confirmPassword) {
      setState(() {
        errorMessage = 'Passwords do not match.';
      });

      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      await _authService.createAccountWithEmail(
        email: email,
        password: password,
      );
      if (!mounted) return;

      await _navigateToHome();
    } on FirebaseAuthException catch (e) {
      debugPrint('Account creation failed with exception, $e');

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

  /// Navigates to the home screen, clearing the navigation stack so the user cannot return to the sign-up or login
  /// screens via back navigation.
  Future<void> _navigateToHome() async {
    await Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute<void>(
        builder: (_) => const HomeRoute(),
      ),
      (Route<void> route) => false,
    );
  }

  /// Maps Firebase Auth error codes to user-facing messages.
  String _mapFirebaseError(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'An account with this email already exists.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      case 'operation-not-allowed':
        return 'Account creation is currently disabled.';
      default:
        return 'Account creation failed. Please try again.';
    }
  }

  @override
  Widget build(BuildContext context) => CreateAccountView(this);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }
}
