import 'package:flutter/material.dart';

import '../../services/auth/auth_service.dart';
import 'onboarding_controller.dart';

/// Entry point for the login screen.
///
/// Accepts an [AuthService] dependency so the controller can perform authentication operations without creating its own
/// service instance.
class OnboardingRoute extends StatefulWidget {
  /// Creates the login route with the required auth service.
  const OnboardingRoute({required this.authService, super.key});

  /// Auth service used by the controller for sign-in operations.
  final AuthService authService;

  @override
  State<OnboardingRoute> createState() => OnboardingController();
}
