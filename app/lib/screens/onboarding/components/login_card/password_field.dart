part of '../login_card.dart';

/// Renders the password input section within the login card.
///
/// Displays a label above a filled text field with a lock icon prefix and a
/// visibility toggle suffix. Submitting the field triggers the sign-in action.
class _PasswordField extends StatelessWidget {
  const _PasswordField({
    required this.state,
  });

  /// Controller for accessing the password text editing controller and
  /// toggling visibility state.
  final OnboardingController state;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final ThemeData theme = context.theme;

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
