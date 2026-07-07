import 'package:flutter/material.dart';

import '../../services/auth/auth_service.dart';
import 'create_account_controller.dart';

/// Entry point for the account creation screen.
///
/// Accepts an [AuthService] dependency so the controller can create accounts without instantiating its own service.
class CreateAccountRoute extends StatefulWidget {
  /// Creates the account creation route with the required auth service.
  const CreateAccountRoute({required this.authService, super.key});

  /// Auth service used by the controller for account creation.
  final AuthService authService;

  @override
  State<CreateAccountRoute> createState() => CreateAccountController();
}
