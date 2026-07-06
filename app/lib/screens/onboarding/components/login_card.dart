/// Card containing the email/password form and sign-in actions.
library;

import 'package:flutter/material.dart';

import '../../../extensions/build_context_extensions.dart';
import '../../../l10n/app_localizations.dart';
import '../../../theme/insets.dart';
import '../onboarding_controller.dart';

part 'login_card/email_field.dart';
part 'login_card/password_field.dart';
part 'login_card/remember_forgot_row.dart';
part 'login_card/login_button.dart';
part 'login_card/or_divider.dart';
part 'login_card/google_button.dart';

/// Card containing the email/password form and sign-in actions.
///
/// This card matches the design from the onboarding mockup: a "Welcome back" heading, email and password fields, a
/// remember-me row, the primary login button, an "OR" divider, and a Google sign-in button.
class LoginCard extends StatelessWidget {
  /// Creates the login card with required dependencies.
  const LoginCard({
    required this.state,
    super.key,
  });

  /// Controller for accessing form state and triggering sign-in actions.
  final OnboardingController state;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Insets.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              context.l10n.loginWelcomeTitle,
              style: context.theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.xxs),
              child: Text(
                context.l10n.loginWelcomeSubtitle,
                style: context.theme.textTheme.bodyMedium?.copyWith(
                  color: context.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ),
            if (state.errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: Insets.small),
                child: Text(
                  state.errorMessage!,
                  style: context.theme.textTheme.bodySmall?.copyWith(
                    color: context.theme.colorScheme.error,
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.medium),
              child: _EmailField(state: state),
            ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.small),
              child: _PasswordField(state: state),
            ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.small),
              child: _RememberForgotRow(state: state),
            ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.medium),
              child: _LoginButton(state: state),
            ),
            const Padding(
              padding: EdgeInsets.only(top: Insets.small),
              child: _OrDivider(),
            ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.small),
              child: _GoogleButton(state: state),
            ),
          ],
        ),
      ),
    );
  }
}
