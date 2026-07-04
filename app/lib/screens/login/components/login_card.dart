import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../theme/insets.dart';
import '../login_controller.dart';

/// Card containing the email/password form and sign-in actions.
///
/// This card matches the design from the onboarding mockup: a "Welcome back" heading, email and password fields, a
/// remember-me row, the primary login button, an "OR" divider, and a Google sign-in button.
class LoginCard extends StatelessWidget {
  /// Creates the login card with required dependencies.
  const LoginCard({
    required this.state,
    required this.theme,
    required this.l10n,
    super.key,
  });

  /// Controller for accessing form state and triggering sign-in actions.
  final LoginController state;

  /// Theme data for styling.
  final ThemeData theme;

  /// Localization instance for display strings.
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Insets.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              l10n.loginWelcomeTitle,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.xxSmall),
              child: Text(
                l10n.loginWelcomeSubtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ),
            if (state.errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: Insets.small),
                child: Text(
                  state.errorMessage!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.medium),
              child: _EmailField(state: state, l10n: l10n, theme: theme),
            ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.small),
              child: _PasswordField(state: state, l10n: l10n, theme: theme),
            ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.small),
              child: _RememberForgotRow(state: state, l10n: l10n, theme: theme),
            ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.medium),
              child: _LoginButton(state: state, l10n: l10n, theme: theme),
            ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.small),
              child: _OrDivider(l10n: l10n, theme: theme),
            ),
            Padding(
              padding: const EdgeInsets.only(top: Insets.small),
              child: _GoogleButton(state: state, l10n: l10n, theme: theme),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmailField extends StatelessWidget {
  const _EmailField({
    required this.state,
    required this.l10n,
    required this.theme,
  });

  final LoginController state;
  final AppLocalizations l10n;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          l10n.loginEmailLabel,
          style: theme.textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: Insets.xSmall),
          child: TextField(
            controller: state.emailController,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.mail_outline),
              hintText: l10n.loginEmailHint,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: theme.colorScheme.onSurface.withValues(alpha: 0.05),
            ),
          ),
        ),
      ],
    );
  }
}

class _PasswordField extends StatelessWidget {
  const _PasswordField({
    required this.state,
    required this.l10n,
    required this.theme,
  });

  final LoginController state;
  final AppLocalizations l10n;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          l10n.loginPasswordLabel,
          style: theme.textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: Insets.xSmall),
          child: TextField(
            controller: state.passwordController,
            obscureText: state.obscurePassword,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => state.signInWithEmail(),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.lock_outline),
              hintText: l10n.loginPasswordHint,
              suffixIcon: IconButton(
                icon: Icon(
                  state.obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                ),
                onPressed: state.togglePasswordVisibility,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: theme.colorScheme.onSurface.withValues(alpha: 0.05),
            ),
          ),
        ),
      ],
    );
  }
}

class _RememberForgotRow extends StatelessWidget {
  const _RememberForgotRow({
    required this.state,
    required this.l10n,
    required this.theme,
  });

  final LoginController state;
  final AppLocalizations l10n;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        SizedBox(
          height: 24,
          width: 24,
          child: Checkbox(
            value: state.rememberMe,
            onChanged: (bool? value) => state.toggleRememberMe(value: value),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: Insets.xSmall),
          child: Text(
            l10n.loginRememberMe,
            style: theme.textTheme.bodySmall,
          ),
        ),
        const Spacer(),
        TextButton(
          onPressed: () {
            // Forgot password flow would go here.
          },
          child: Text(
            l10n.loginForgotPassword,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
        ),
      ],
    );
  }
}

class _LoginButton extends StatelessWidget {
  const _LoginButton({
    required this.state,
    required this.l10n,
    required this.theme,
  });

  final LoginController state;
  final AppLocalizations l10n;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: state.isLoading ? null : state.signInWithEmail,
        style: FilledButton.styleFrom(
          backgroundColor: theme.colorScheme.onSurface,
          foregroundColor: theme.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
        child: state.isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: theme.colorScheme.surface,
                ),
              )
            : Text(
                l10n.loginButton,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider({
    required this.l10n,
    required this.theme,
  });

  final AppLocalizations l10n;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final Color dividerColor = theme.colorScheme.onSurface.withValues(alpha: 0.2);

    return Row(
      children: <Widget>[
        Expanded(child: Divider(color: dividerColor)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Insets.small),
          child: Text(
            l10n.loginOrDivider,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
        ),
        Expanded(child: Divider(color: dividerColor)),
      ],
    );
  }
}

class _GoogleButton extends StatelessWidget {
  const _GoogleButton({
    required this.state,
    required this.l10n,
    required this.theme,
  });

  final LoginController state;
  final AppLocalizations l10n;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: state.isLoading ? null : state.signInWithGoogle,
        icon: const Text(
          'G',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF4285F4),
          ),
        ),
        label: Text(
          l10n.loginGoogleButton,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: theme.colorScheme.onSurface,
          ),
        ),
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          side: BorderSide(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.2),
          ),
        ),
      ),
    );
  }
}
